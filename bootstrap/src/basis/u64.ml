open RudimentsInt0
open RudimentsFunctions

module T = struct
  module U = struct
    type t = int64

    let hash_fold t state =
      Hash.State.Gen.init state
      |> Hash.State.Gen.fold_u64 1 ~f:(fun _ -> t)
      |> Hash.State.Gen.fini

    let cmp t0 t1 =
      let open Cmp in
      let rel = Int64.unsigned_compare t0 t1 in
      match Stdlib.(rel < 0), Stdlib.(rel = 0) with
      | true, _ -> Lt
      | false, true -> Eq
      | false, false -> Gt

    let zero = Int64.zero

    let one = Int64.one

    let to_string ?(sign=Fmt.sign_default) ?(alt=Fmt.alt_default) ?(zpad=Fmt.zpad_default)
      ?(width=Fmt.width_default) ?(radix=Fmt.radix_default) ?(pretty=Fmt.pretty_default) t =
      let rec fn accum ndigits t = begin
        match Stdlib.(Int64.(unsigned_compare t 0L) = 0)
              && Stdlib.(not zpad || (ndigits >= width)) with
        | true -> begin
            (match sign with Implicit -> "" | Explicit -> "+" | Space -> " ")
            ^ (match alt with
              | true -> begin
                  match radix with
                  | Bin -> "0b"
                  | Oct -> "0o"
                  | Dec -> ""
                  | Hex -> "0x"
                end
              | false -> ""
            )
            ^ (Stdlib.String.concat "" (match ndigits with 0 -> ["0"] | _ -> accum))
            ^ (match pretty with false -> "" | true -> "u")
          end
        | _ -> begin
            let divisor, group = match radix with
              | Bin -> 2L, 8
              | Oct -> 8L, 3
              | Dec -> 10L, 3
              | Hex -> 16L, 4
            in
            let sep = match alt && Stdlib.(ndigits > 0) && Stdlib.((ndigits mod group) = 0) with
              | true -> ["_"]
              | false -> []
            in
            let digit = Stdlib.String.init 1 (fun _ ->
              (Stdlib.String.get "0123456789abcdef" Int64.(to_int (unsigned_rem t divisor)))) in
            let t' = Int64.unsigned_div t divisor in
            fn (digit :: (sep @ accum)) Stdlib.(succ ndigits) t'
          end
      end in
      fn [] 0 t

    let fmt ?pad ?just ?sign ?alt ?zpad ?width ?radix ?pretty t formatter =
      Fmt.fmt ?pad ?just ?width (to_string ?sign ?alt ?zpad ?width ?radix ?pretty t) formatter

    let pp t formatter =
      fmt ~alt:true t formatter
  end
  include U
  include Cmpable.MakeZero(U)
  include Identifiable.Make(U)

  (* Native comparison functions, which are much faster than those derived from [cmp]. Unlike values
   * re-exported by functors, these are known functions, so callers in other modules call (or
   * inline) them directly. *)
  module NativeCmp = struct
    let cmp = U.cmp

    let ( >= ) (t0:t) (t1:t) =
      Stdlib.((Int64.unsigned_compare t0 t1) >= 0)

    let ( <= ) (t0:t) (t1:t) =
      Stdlib.((Int64.unsigned_compare t0 t1) <= 0)

    let ( = ) (t0:t) (t1:t) =
      Int64.equal t0 t1

    let ( > ) (t0:t) (t1:t) =
      Stdlib.((Int64.unsigned_compare t0 t1) > 0)

    let ( < ) (t0:t) (t1:t) =
      Stdlib.((Int64.unsigned_compare t0 t1) < 0)

    let ( <> ) (t0:t) (t1:t) =
      Stdlib.not (Int64.equal t0 t1)

    let min (t0:t) (t1:t) =
      match t0 <= t1 with
      | true -> t0
      | false -> t1

    let max (t0:t) (t1:t) =
      match t0 < t1 with
      | true -> t1
      | false -> t0
  end
  include NativeCmp

  let of_string s =
    match Stdlib.String.split_on_char 'x' s with
    | "0" :: _ -> Int64.of_string s (* Has 0x prefix. *)
    | _ -> begin
        (* Prefix with "0u" so that the string is interpreted as unsigned. *)
        Int64.of_string ("0u" ^ s)
      end

  let cf_ffff_ffff_ffff = 0xf_ffff_ffff_ffffL
  let c7ff = 0x7ffL
  let c10_0000_0000_0000 = 0x10_0000_0000_0000L

  let of_real r =
    match Float.classify_float r with
    | FP_normal -> begin
        match Stdlib.(Float.(compare r 0.) >= 0) with
        | false -> zero
        | true -> begin
            let bits = Int64.bits_of_float r in
            let biased_exponent = Int64.(to_int (logand (shift_right_logical bits 52) c7ff)) in
            match Stdlib.(biased_exponent >= 1023) with
            | false -> zero
            | true -> begin
                let exponent = Stdlib.(biased_exponent - 1023) in
                let significand = Int64.(logor c10_0000_0000_0000 (logand bits cf_ffff_ffff_ffff)) in
                match Stdlib.(exponent < 52), Stdlib.(exponent < 116) with
                | true, _ -> Int64.shift_right_logical significand Stdlib.(52 - exponent)
                | false, true -> Int64.shift_left significand Stdlib.(exponent - 52)
                | false, false -> zero
              end
          end
      end
    | FP_subnormal
    | FP_zero
    | FP_infinite -> zero
    | FP_nan -> halt "Not a number"

  let c8000_0000_0000_0000 = of_string "0x8000_0000_0000_0000"
  let c43e0_0000_0000_0000 = of_string "0x43e0_0000_0000_0000"

  let to_real t =
    match Stdlib.(Int64.(compare (logand t c8000_0000_0000_0000) zero) = 0) with
    | true -> Int64.to_float t
    | false -> begin
        let fraction = Int64.(logand (shift_right_logical t 11) cf_ffff_ffff_ffff) in
        let exponent = c43e0_0000_0000_0000 in
        let bits = Int64.logor exponent fraction in
        Int64.float_of_bits bits
      end

  let bits_of_i64 x =
    x

  let bits_to_i64 t =
    t

  let like_of_i64_opt x =
    match Stdlib.(Int64.(compare x 0L) < 0) with
    | true -> None
    | false -> Some x

  let like_to_i64_opt t =
    match t >= 0x8000_0000_0000_0000L with
    | true -> None
    | false -> Some t

  let like_of_i64_hlt x =
    match like_of_i64_opt x with
    | None -> halt "Lossy conversion"
    | Some t -> t

  let like_to_i64_hlt t =
    match like_to_i64_opt t with
    | None -> halt "Lossy conversion"
    | Some x -> x

  let extend_of_int x =
    Int64.of_int x

  let trunc_to_int t =
    Int64.to_int t

  let narrow_to_int_opt t =
    match Stdlib.(t > (Int64.of_int Int.max_int)) with
    | true -> None
    | false -> Some (Int64.to_int t)

  let narrow_to_int_hlt t =
    match narrow_to_int_opt t with
    | None -> halt "Lossy conversion"
    | Some x -> x

  let min_value = zero

  let max_value = Int64.minus_one

  let succ t =
    Int64.add t one

  let pred t =
    Int64.sub t one

  let bit_and t0 t1 =
    Int64.logand t0 t1

  let bit_or t0 t1 =
    Int64.logor t0 t1

  let bit_xor t0 t1 =
    Int64.logxor t0 t1

  let bit_not t =
    Int64.lognot t

  let bit_sl ~shift t =
    Int64.shift_left t shift

  let bit_sr ~shift t =
    Int64.shift_right_logical t shift

  let ( + ) t0 t1 =
    Int64.add t0 t1

  let ( - ) t0 t1 =
    Int64.sub t0 t1

  let ( * ) t0 t1 =
    Int64.mul t0 t1

  let ( / ) t0 t1 =
    Int64.unsigned_div t0 t1

  let ( % ) t0 t1 =
    Int64.unsigned_rem t0 t1

  let ( ** ) t0 t1 =
    (* Decompose the exponent to limit algorithmic complexity. *)
    let rec fn r p n = begin
      match n = zero with
      | true -> r
      | false -> begin
          let r' =
            match (bit_and n one) = zero with
            | true -> r
            | false -> r * p
          in
          let p' = p * p in
          let n' = bit_sr ~shift:1 n in
          fn r' p' n'
        end
    end in
    fn one t0 t1

  let ( // ) t0 t1 =
    (to_real t0) /. (to_real t1)

  external bit_pop: t -> uns = "hemlock_u64_bit_pop"
  external bit_clz: t -> uns = "hemlock_u64_bit_clz"
  external bit_ctz: t -> uns = "hemlock_u64_bit_ctz"

  module V = struct
    type nonrec t = t

    let bit_length = 64

    let cmp = cmp
    let zero = zero
    let one = one
    let of_uns t = Intnb.native_uzext t
    let ( + ) = ( + )
    let ( - ) = ( - )
    let bit_and = bit_and
    let bit_sl = bit_sl
    let bit_clz = bit_clz
  end
  include Intnb.MakeDerived(V)

  (* Restore the native comparison functions shadowed by [Intnb.MakeDerived]. *)
  include NativeCmp
end
include T

module W = struct
  include T

  let trunc_of_word w =
    w

  let extend_to_word t =
    t
end

module UZ = Convert.Make_wbU_wZ(W)(Zint)
let trunc_of_zint = UZ.trunc_of_x
let extend_to_zint = UZ.extend_to_x
let narrow_of_zint_opt = UZ.narrow_of_x_opt
let narrow_of_zint_hlt = UZ.narrow_of_x_hlt

module UN = Convert.Make_wbU_wN(W)(Nat)
let trunc_of_nat = UN.trunc_of_u
let extend_to_nat = UN.extend_to_u
let narrow_of_nat_opt = UN.narrow_of_u_opt
let narrow_of_nat_hlt = UN.narrow_of_u_hlt

module UX512 = Convert.Make_wbU_wX(W)(I512)
let trunc_of_i512 = UX512.trunc_of_x
let extend_to_i512 = UX512.extend_to_x
let narrow_of_i512_opt = UX512.narrow_of_x_opt
let narrow_of_i512_hlt = UX512.narrow_of_x_hlt

module UU512 = Convert.Make_wbU_wU(W)(U512)
let trunc_of_u512 = UU512.trunc_of_u
let extend_to_u512 = UU512.extend_to_u
let narrow_of_u512_opt = UU512.narrow_of_u_opt
let narrow_of_u512_hlt = UU512.narrow_of_u_hlt

module UX256 = Convert.Make_wbU_wX(W)(I256)
let trunc_of_i256 = UX256.trunc_of_x
let extend_to_i256 = UX256.extend_to_x
let narrow_of_i256_opt = UX256.narrow_of_x_opt
let narrow_of_i256_hlt = UX256.narrow_of_x_hlt

module UU256 = Convert.Make_wbU_wU(W)(U256)
let trunc_of_u256 = UU256.trunc_of_u
let extend_to_u256 = UU256.extend_to_u
let narrow_of_u256_opt = UU256.narrow_of_u_opt
let narrow_of_u256_hlt = UU256.narrow_of_u_hlt

module UX128 = Convert.Make_wbU_wX(W)(I128)
let trunc_of_i128 = UX128.trunc_of_x
let extend_to_i128 = UX128.extend_to_x
let narrow_of_i128_opt = UX128.narrow_of_x_opt
let narrow_of_i128_hlt = UX128.narrow_of_x_hlt

module UU128 = Convert.Make_wbU_wU(W)(U128)
let trunc_of_u128 = UU128.trunc_of_u
let extend_to_u128 = UU128.extend_to_u
let narrow_of_u128_opt = UU128.narrow_of_u_opt
let narrow_of_u128_hlt = UU128.narrow_of_u_hlt
