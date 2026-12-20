open RudimentsFunctions
open IntnbIntf

module MakeDerived (T : IDerived) : SDerived with type t := T.t = struct
  include Cmpable.MakeZero(T)

  let is_pow2 t =
    match t > T.zero with
    | false -> false
    | true -> (T.bit_and t T.(t - one)) = T.zero

  let floor_pow2 t =
    match T.cmp t T.one with
    | Lt -> halt "Invalid input"
    | Eq -> t
    | Gt -> begin
        let nb = T.bit_length in
        let lz = T.bit_clz t in
        T.bit_sl ~shift:Stdlib.(nb - 1 - lz) T.one
      end

  let ceil_pow2 t =
    match T.cmp t T.one with
    | Lt -> halt "Invalid input"
    | Eq -> t
    | Gt -> begin
        let nb = T.bit_length in
        match T.bit_clz T.(t - one) with
        | 0 -> T.zero
        | lz -> T.bit_sl ~shift:Stdlib.(nb - lz) T.one
      end

  let floor_lg_opt t =
    match T.cmp t T.zero with
    | Lt | Eq -> None
    | Gt -> begin
        let nb = T.bit_length in
        let lz = T.bit_clz t in
        Some Stdlib.(nb - 1 - lz)
      end

  let floor_lg t =
    match floor_lg_opt t with
    | None -> halt "Invalid input"
    | Some x -> x

  let ceil_lg t =
    match floor_lg_opt t with
    | None -> halt "Invalid input"
    | Some x -> Stdlib.(x + (match is_pow2 t with true -> 0 | false -> 1))

  let min t0 t1 =
    match t0 <= t1 with
    | true -> t0
    | false -> t1

  let max t0 t1 =
    match t0 < t1 with
    | true -> t1
    | false -> t0
end

(* Native (63-bit) integer helpers. Values are stored in OCaml's native `int`; unsigned values use
 * the full `Sys.int_size`-bit representation, i.e. the sign bit is the most significant value bit. *)

let native_icmp (t0:int) (t1:int) =
  match Stdlib.(t0 < t1), Stdlib.(t0 = t1) with
  | true, _ -> Cmp.Lt
  | false, true -> Cmp.Eq
  | false, false -> Cmp.Gt

let native_ucmp (t0:int) (t1:int) =
  native_icmp (t0 lxor Stdlib.min_int) (t1 lxor Stdlib.min_int)

(* Zero-extend a native unsigned integer to 64 bits. *)
let native_uzext (t:int) =
  Int64.(logand (of_int t) max_int)

let native_udiv (t0:int) (t1:int) =
  match Stdlib.(t0 >= 0 && t1 > 0) with
  | true -> Stdlib.(t0 / t1)
  | false -> Int64.(to_int (div (native_uzext t0) (native_uzext t1)))

let native_urem (t0:int) (t1:int) =
  match Stdlib.(t0 >= 0 && t1 > 0) with
  | true -> Stdlib.(t0 mod t1)
  | false -> Int64.(to_int (rem (native_uzext t0) (native_uzext t1)))

let native_uto_real (t:int) =
  Int64.to_float (native_uzext t)

external native_bit_pop: int -> int = "hemlock_intnb_bit_pop" [@@noalloc]
external native_bit_clz: int -> int = "hemlock_intnb_bit_clz" [@@noalloc]
external native_bit_ctz: int -> int = "hemlock_intnb_bit_ctz" [@@noalloc]

module type ICommon = sig
  include I
  val signed: bool
end

module type SCommon = sig
  type t

  include S with type t := t
  include SNarrow with type t := t

  val narrow: t -> int
  val widen: t -> int
end

module MakeCommon (T : ICommon) : SCommon with type t := uns = struct
  module U = struct
    type t = int

    (* Number of leading (unused) bits in the native representation. *)
    let nlb = Stdlib.(Sys.int_size - T.bit_length)

    let () = assert Stdlib.(nlb >= 0)

    let hash_fold t state =
      Hash.State.Gen.init state
      |> Hash.State.Gen.fold_u64 1 ~f:(fun _ ->
        match T.signed with
        | true -> Int64.of_int t
        | false -> native_uzext t
      )
      |> Hash.State.Gen.fini

    let widen t =
      match nlb with
      | 0 -> t
      | _ -> begin
          match T.signed with
          | false -> Stdlib.(((1 lsl T.bit_length) - 1) land t)
          | true -> Stdlib.((t lsl nlb) asr nlb)
        end

    let narrow t =
      match nlb with
      | 0 -> t
      | _ -> begin
          match T.signed with
          | false -> Stdlib.(((1 lsl T.bit_length) - 1) land t)
          | true ->
            Stdlib.(((t asr (Sys.int_size - 1)) lsl (T.bit_length - 1))
              lor (((1 lsl (T.bit_length - 1)) - 1) land t))
        end

    let cmp t0 t1 =
      assert Stdlib.(narrow t0 = t0);
      assert Stdlib.(narrow t1 = t1);
      match T.signed || Stdlib.(nlb > 0) with
      | true -> native_icmp t0 t1
      | false -> native_ucmp t0 t1

    let narrow_of_signed s =
      match T.signed with
      | true -> narrow (uns_of_sint s)
      | false -> begin
          match nlb with
          | 0 -> uns_of_sint s
          | _ -> Stdlib.(((1 lsl T.bit_length) - 1) land (uns_of_sint s))
        end

    let narrow_of_unsigned u =
      match T.signed with
      | true -> begin
          match nlb with
          | 0 -> u
          | _ -> Stdlib.((u lsl nlb) asr nlb)
        end
      | false -> narrow u

    let lbfill t =
      match nlb with
      | 0 -> t
      | _ -> begin
          let mask = Stdlib.((1 lsl T.bit_length) - 1) in
          let lb = lnot mask in
          Stdlib.(lb lor t)
        end

    let lbclear t =
      match T.signed with
      | false -> t
      | true -> begin
          match nlb with
          | 0 -> begin
              (* Leading bits are already zeros. *)
              assert Stdlib.(narrow t = t);
              t
            end
          | _ -> begin
              let mask = Stdlib.((1 lsl T.bit_length) - 1) in
              Stdlib.(t land mask)
            end
        end

    let of_real r =
      (* OCaml handles overflow poorly, but this deficiency has no anticipated impact on
       * bootstrapping. *)
      match T.signed || Stdlib.(r >= 0.) with
      | true -> narrow (Stdlib.int_of_float r)
      | false -> 0

    let to_real t =
      assert Stdlib.(narrow t = t);
      match T.signed with
      | true -> Stdlib.float_of_int t
      | false -> native_uto_real t

    let of_string s =
      narrow (Stdlib.int_of_string s)

    let to_string ?(sign=Fmt.sign_default) ?(alt=Fmt.alt_default) ?(zpad=Fmt.zpad_default)
      ?(width=Fmt.width_default) ?(radix=Fmt.radix_default) ?(pretty=Fmt.pretty_default) t =
      assert Stdlib.(narrow t = t);
      let rec fn accum ndigits is_neg t = begin
        match Stdlib.(t = 0) && Stdlib.(not zpad || (ndigits >= width)) with
        | true -> begin
            (match sign, is_neg with
              | Implicit, false -> ""
              | Explicit, false -> "+"
              | Space, false -> " "
              | _, true -> "-"
            )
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
            ^ (match pretty with
              | false -> ""
              | true ->
                (match T.signed with false -> "u" | true -> "i") ^ (Stdlib.string_of_int T.bit_length)
            )
          end
        | _ -> begin
            let divisor, group = match radix with
              | Bin -> 2, 8
              | Oct -> 8, 3
              | Dec -> 10, 3
              | Hex -> 16, 4
            in
            let sep = match alt && Stdlib.(ndigits > 0) && Stdlib.((ndigits mod group) = 0) with
              | true -> ["_"]
              | false -> []
            in
            let digit = Stdlib.String.init 1 (fun _ ->
              (Stdlib.String.get "0123456789abcdef" (native_urem t divisor))) in
            let t' = native_udiv t divisor in
            fn (digit :: (sep @ accum)) Stdlib.(succ ndigits) is_neg t'
          end
      end in
      match T.signed && Stdlib.(t < 0) with
      | false -> fn [] 0 false t
      | true -> fn [] 0 true (Stdlib.( ~- ) t)

    let fmt ?pad ?just ?sign ?alt ?zpad ?width ?radix ?pretty t formatter =
      Fmt.fmt ?pad ?just ?width (to_string ?sign ?alt ?zpad ?width ?radix ?pretty t) formatter

    let pp t formatter =
      fmt ~alt:true ~pretty:true t formatter

    let zero = 0

    let one = 1

    let min_value = zero

    let max_value = narrow Stdlib.(zero - one)

    let succ t =
      widen Stdlib.(succ t)

    let pred t =
      widen Stdlib.(pred t)

    let bit_and t0 t1 =
      widen Stdlib.(t0 land t1)

    let bit_or t0 t1 =
      widen Stdlib.(t0 lor t1)

    let bit_xor t0 t1 =
      widen Stdlib.(t0 lxor t1)

    let bit_not t =
      widen Stdlib.(lnot t)

    let bit_sl ~shift t =
      widen Stdlib.(t lsl shift)

    let bit_sr ~shift t =
      widen Stdlib.(t lsr shift)

    let bit_pop t =
      native_bit_pop (lbclear t)

    let bit_clz t =
      Stdlib.(native_bit_clz (lbclear t) - nlb)

    let bit_ctz t =
      native_bit_ctz (lbfill t)

    let ( + ) t0 t1 =
      widen Stdlib.(t0 + t1)

    let ( - ) t0 t1 =
      widen Stdlib.(t0 - t1)

    let ( * ) t0 t1 =
      widen Stdlib.(t0 * t1)

    let ( / ) t0 t1 =
      match T.signed with
      | true -> widen Stdlib.(t0 / t1)
      | false -> widen (native_udiv t0 t1)

    let ( % ) t0 t1 =
      match T.signed with
      | true -> widen Stdlib.(t0 mod t1)
      | false -> widen (native_urem t0 t1)

    let ( ** ) t0 t1 =
      (* Decompose the exponent to limit algorithmic complexity. *)
      let neg, n = match T.signed && Stdlib.(t1 < 0) with
        | true -> true, Stdlib.(~- t1)
        | false -> false, t1
      in
      let rec fn r p n = begin
        match n with
        | 0 -> r
        | _ -> begin
            let r' = match bit_and n 1 with
              | 0 -> r
              | 1 -> r * p
              | _ -> assert false
            in
            let p' = Stdlib.(p * p) in
            let n' = bit_sr ~shift:1 n in
            fn r' p' n'
          end
      end in
      let r = fn 1 t0 n in
      narrow (
        match neg with
        | false -> r
        | true -> Stdlib.(1 / r)
      )

    let ( // ) t0 t1 =
      assert Stdlib.(narrow t0 = t0);
      assert Stdlib.(narrow t1 = t1);
      Stdlib.((to_real t0) /. (to_real t1))
  end
  include U
  include Identifiable.Make(U)
  include Cmpable.MakeZero(U)
  module V = struct
    include U

    let bit_length = T.bit_length

    let of_uns t =
      U.narrow_of_unsigned t
  end
  include MakeDerived(V)
end

module MakeI (T : I) : SI with type t := sint = struct
  module U = struct
    module V = struct
      module W = struct
        type t = sint
        let bit_length = T.bit_length
        let signed = true
      end
      include W
      include MakeCommon(W)
    end
    type t = sint

    let hash_fold t state =
      state
      |> V.hash_fold (uns_of_sint t)

    let cmp t0 t1 =
      V.cmp (uns_of_sint t0) (uns_of_sint t1)

    let narrow_of_signed x =
      sint_of_uns (V.narrow_of_signed x)

    let narrow_of_unsigned x =
      sint_of_uns (V.narrow_of_unsigned x)

    let widen t =
      V.widen t

    let of_real r =
      sint_of_uns (V.of_real r)

    let to_real t =
      V.to_real t

    let of_string s =
      sint_of_uns (V.of_string s)

    let to_string ?sign ?alt ?zpad ?width ?radix ?pretty t =
      V.to_string ?sign ?alt ?zpad ?width ?radix ?pretty (uns_of_sint t)

    let fmt ?pad ?just ?sign ?alt ?zpad ?width ?radix ?pretty t formatter =
      V.fmt ?pad ?just ?sign ?alt ?zpad ?width ?radix ?pretty (uns_of_sint t) formatter

    let pp t formatter =
      fmt ~alt:true ~pretty:true t formatter

    let zero = sint_of_uns V.zero

    let one = sint_of_uns V.one

    let min_value = sint_of_uns (V.narrow Stdlib.min_int)

    let max_value = sint_of_uns (V.narrow Stdlib.max_int)

    let succ t =
      sint_of_uns (V.succ (uns_of_sint t))

    let pred t =
      sint_of_uns (V.pred (uns_of_sint t))

    let bit_and t0 t1 =
      sint_of_uns (V.bit_and (uns_of_sint t0) (uns_of_sint t1))

    let bit_or t0 t1 =
      sint_of_uns (V.bit_or (uns_of_sint t0) (uns_of_sint t1))

    let bit_xor t0 t1 =
      sint_of_uns (V.bit_xor (uns_of_sint t0) (uns_of_sint t1))

    let bit_not t =
      sint_of_uns (V.bit_not (uns_of_sint t))

    let bit_sl ~shift t =
      sint_of_uns (V.bit_sl ~shift (uns_of_sint t))

    let bit_sr ~shift t =
      sint_of_uns (V.widen Stdlib.(t asr shift))

    let bit_pop t =
      V.bit_pop (uns_of_sint t)

    let bit_clz t =
      V.bit_clz (uns_of_sint t)

    let bit_ctz t =
      V.bit_ctz (uns_of_sint t)

    let is_pow2 t =
      V.is_pow2 (uns_of_sint t)

    let floor_pow2 t =
      sint_of_uns (V.floor_pow2 (uns_of_sint t))

    let ceil_pow2 t =
      sint_of_uns (V.ceil_pow2 (uns_of_sint t))

    let floor_lg t =
      sint_of_uns (V.floor_lg (uns_of_sint t))

    let ceil_lg t =
      sint_of_uns (V.ceil_lg (uns_of_sint t))

    let ( + ) t0 t1 =
      sint_of_uns (V.( + ) (uns_of_sint t0) (uns_of_sint t1))

    let ( - ) t0 t1 =
      sint_of_uns (V.( - ) (uns_of_sint t0) (uns_of_sint t1))

    let ( * ) t0 t1 =
      sint_of_uns (V.( * ) (uns_of_sint t0) (uns_of_sint t1))

    let ( / ) t0 t1 =
      sint_of_uns (V.( / ) (uns_of_sint t0) (uns_of_sint t1))

    let ( % ) t0 t1 =
      sint_of_uns (V.( % ) (uns_of_sint t0) (uns_of_sint t1))

    let ( ** ) t0 t1 =
      sint_of_uns (V.( ** ) (uns_of_sint t0) (uns_of_sint t1))

    let ( // ) t0 t1 =
      V.( // ) (uns_of_sint t0) (uns_of_sint t1)

    let min t0 t1 =
      sint_of_uns (V.min (uns_of_sint t0) (uns_of_sint t1))

    let max t0 t1 =
      sint_of_uns (V.max (uns_of_sint t0) (uns_of_sint t1))

    let neg_one =
      V.(narrow Stdlib.(zero - one))

    let ( ~- ) t =
      assert Stdlib.(V.narrow t = t);
      sint_of_uns (Stdlib.( ~- ) t)

    let ( ~+) t =
      assert Stdlib.(V.narrow t = t);
      t

    let neg t =
      assert Stdlib.(V.narrow t = t);
      -t

    let abs t =
      assert Stdlib.(V.narrow t = t);
      V.narrow (Stdlib.abs t)
  end
  include U
  include Identifiable.Make(U)
  include Cmpable.MakeZero(U)
end

module MakeU (T : I) : SU with type t := uns = struct
  module U = struct
    type t = uns
    let bit_length = T.bit_length
    let signed = false
  end
  include U
  include MakeCommon(U)
end
