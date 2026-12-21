open RudimentsInt0

type t = u128

let pp = u128_pp_x

module State = struct
  type t = u128

  let pp = u128_pp_x

  let empty = u128_zero

  let of_u128 u =
    u

  let seed = Entropy.seed

  module Gen = struct
    type outer = t
    (* The 128-bit values are stored as pairs of 64-bit words rather than as `u128` values, so that
     * hashing does not have to construct intermediate `u128` values. *)
    type t = {
      (* Hash state. *)
      h1: u64;
      h2: u64;
      (* Number of u128 blocks folded. *)
      nfolded: uns;
      (* The bottom nrem bytes of rem_{lo,hi} are remainder bytes that have yet to be hashed, and the
       * top pad bytes are always zeroed. *)
      rem_lo: u64;
      rem_hi: u64;
      nrem: uns;
    }

    let init state =
      let h1, h2 = u128_to_tup state in
      {
        h1;
        h2;
        nfolded=0;
        rem_lo=Int64.zero;
        rem_hi=Int64.zero;
        nrem=0;
      }

    let[@inline] rotl x r =
      Int64.logor (Int64.shift_left x r) (Int64.shift_right_logical x (64 - r))

    let fmix_c1 = 0xff51afd7ed558ccdL
    let fmix_c2 = 0xc4ceb9fe1a85ec53L

    let[@inline] fmix k =
      let k = Int64.(logxor k (shift_right_logical k 33)) in
      let k = Int64.(mul k fmix_c1) in
      let k = Int64.(logxor k (shift_right_logical k 33)) in
      let k = Int64.(mul k fmix_c2) in
      let k = Int64.(logxor k (shift_right_logical k 33)) in
      k

    let hash_c1 = 0x87c37b91114253d5L
    let hash_c2 = 0x4cf5ad432745937fL

    (* Hash the block (k1, k2) into the state of `t`, and set the remainder to (rem_lo, rem_hi, nrem).
    *)
    let hash k1 k2 ~rem_lo ~rem_hi ~nrem t =
      let k1 = Int64.mul k1 hash_c1 in
      let k1 = rotl k1 31 in
      let k1 = Int64.mul k1 hash_c2 in
      let h1 = Int64.logxor t.h1 k1 in

      let h1 = rotl h1 27 in
      let h1 = Int64.add h1 t.h2 in
      let h1 = Int64.(add (mul h1 5L) 0x52dce729L) in

      let k2 = Int64.mul k2 hash_c2 in
      let k2 = rotl k2 33 in
      let k2 = Int64.mul k2 hash_c1 in
      let h2 = Int64.logxor t.h2 k2 in

      let h2 = rotl h2 31 in
      let h2 = Int64.add h2 h1 in
      let h2 = Int64.(add (mul h2 5L) 0x38495ab5L) in

      {h1; h2; nfolded=Stdlib.succ t.nfolded; rem_lo; rem_hi; nrem}

    let fold_u128 n ~f t =
      let feed u t = begin
        match Stdlib.(t.nrem = 0) with
        | true -> begin
            let k1, k2 = u128_to_tup u in
            hash k1 k2 ~rem_lo:t.rem_lo ~rem_hi:t.rem_hi ~nrem:t.nrem t
          end
        | false -> begin
            let rem = u128_of_tup (t.rem_lo, t.rem_hi) in
            let u' = u128_bit_or rem (u128_bit_sl ~shift:t.nrem u) in
            let rem_lo, rem_hi = u128_to_tup (u128_bit_sr ~shift:Stdlib.(16 - t.nrem) u) in
            let k1, k2 = u128_to_tup u' in
            hash k1 k2 ~rem_lo ~rem_hi ~nrem:t.nrem t
          end
      end in
      let rec fn i n ~f t = begin
        match Stdlib.(i = n) with
        | true -> t
        | false -> fn (Stdlib.succ i) n ~f (feed (f i) t)
      end in
      fn 0 n ~f t

    let feed_u64 w t =
      match Stdlib.(t.nrem >= 8) with
      | true -> begin
          (* Complete the block with the low bytes of `w`, and retain its high bytes as the
           * remainder. *)
          let nrem = Stdlib.(t.nrem - 8) in
          let shift = Stdlib.(nrem * 8) in
          let k2 = Int64.(logor t.rem_hi (shift_left w shift)) in
          let rem_lo = match shift with
            | 0 -> Int64.zero
            | _ -> Int64.shift_right_logical w Stdlib.(64 - shift)
          in
          hash t.rem_lo k2 ~rem_lo ~rem_hi:Int64.zero ~nrem t
        end
      | false -> begin
          let shift = Stdlib.(t.nrem * 8) in
          let rem_lo = Int64.(logor t.rem_lo (shift_left w shift)) in
          let rem_hi = match shift with
            | 0 -> t.rem_hi
            | _ -> Int64.(logor t.rem_hi (shift_right_logical w Stdlib.(64 - shift)))
          in
          {t with rem_lo; rem_hi; nrem=Stdlib.(t.nrem + 8)}
        end

    let fold_u64 n ~f t =
      let rec fn i n ~f t = begin
        match Stdlib.(i = n) with
        | true -> t
        | false -> fn (Stdlib.succ i) n ~f (feed_u64 (f i) t)
      end in
      fn 0 n ~f t

    let feed_u8 b t =
      match t.nrem with
      | 15 -> begin
          let k2 = Int64.(logor t.rem_hi (shift_left b 56)) in
          hash t.rem_lo k2 ~rem_lo:Int64.zero ~rem_hi:Int64.zero ~nrem:0 t
        end
      | nrem -> begin
          let shift = Stdlib.(nrem * 8) in
          match Stdlib.(shift < 64) with
          | true -> {t with rem_lo=Int64.(logor t.rem_lo (shift_left b shift)); nrem=Stdlib.succ nrem}
          | false -> begin
              let rem_hi = Int64.(logor t.rem_hi (shift_left b Stdlib.(shift - 64))) in
              {t with rem_hi; nrem=Stdlib.succ nrem}
            end
        end

    let fold_u8 n ~f t =
      let rec fn i n ~f t = begin
        match Stdlib.(i = n) with
        | true -> t
        | false -> fn (Stdlib.succ i) n ~f (feed_u8 (Int64.of_int Stdlib.((f i) land 0xff)) t)
      end in
      fn 0 n ~f t

    let fini t =
      (* Append a byte to the hash input before hashing the remainder that indicates whether whether
       * bytes were folded. This assures that 0-length inputs permute the hash state, and in a way
       * that is distinct from non-empty inputs. *)
      let did_fold = Stdlib.(t.nrem > 0 || t.nfolded > 0) in
      let t' = feed_u8 (match did_fold with false -> Int64.zero | true -> Int64.one) t in
      let len = Int64.of_int Stdlib.((t'.nfolded * 16) + t'.nrem) in

      (* Hash the remainder. *)
      let h2 = match Stdlib.(t'.nrem > 0) with
        | false -> t'.h2
        | true -> begin
            let k2 = Int64.mul t'.rem_hi hash_c2 in
            let k2 = rotl k2 33 in
            let k2 = Int64.mul k2 hash_c1 in
            Int64.logxor t'.h2 k2
          end
      in
      let h1 = match Stdlib.(t'.nrem > 0) with
        | false -> t'.h1
        | true -> begin
            let k1 = Int64.mul t'.rem_lo hash_c1 in
            let k1 = rotl k1 31 in
            let k1 = Int64.mul k1 hash_c2 in
            Int64.logxor t'.h1 k1
          end
      in

      let h1 = Int64.(logxor h1 len) in
      let h2 = Int64.(logxor h2 len) in

      let h1 = Int64.add h1 h2 in
      let h2 = Int64.add h2 h1 in

      let h1 = fmix h1 in
      let h2 = fmix h2 in

      let h1 = Int64.add h1 h2 in
      let h2 = Int64.add h2 h1 in

      u128_of_tup (h1, h2)

    (* Mixed k2 for a remainder whose high word is 1. *)
    let k2_one =
      let k2 = Int64.mul Int64.one hash_c2 in
      let k2 = rotl k2 33 in
      Int64.mul k2 hash_c1

    (* Equivalent to [init state |> fold_u64 1 ~f:(fun _ -> u) |> fini]. Folding a single u64 leaves
     * it in the remainder, and [fini] appends a byte with value 1, so no blocks are hashed, the
     * remainder is (u, 1), and the length is 9. *)
    let hash_u64 u state =
      let h1, h2 = u128_to_tup state in
      let len = 9L in

      let h2 = Int64.logxor h2 k2_one in

      let k1 = Int64.mul u hash_c1 in
      let k1 = rotl k1 31 in
      let k1 = Int64.mul k1 hash_c2 in
      let h1 = Int64.logxor h1 k1 in

      let h1 = Int64.(logxor h1 len) in
      let h2 = Int64.(logxor h2 len) in

      let h1 = Int64.add h1 h2 in
      let h2 = Int64.add h2 h1 in

      let h1 = fmix h1 in
      let h2 = fmix h2 in

      let h1 = Int64.add h1 h2 in
      let h2 = Int64.add h2 h1 in

      u128_of_tup (h1, h2)
  end

  let hash_u64 = Gen.hash_u64
end

let t_of_state (state:State.t) : t =
  state