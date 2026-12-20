open RudimentsInt0
open RudimentsFunctions

module T = struct
  module U = struct
    type t = uns

    let hash_fold t state =
      Hash.State.Gen.init state
      |> Hash.State.Gen.fold_u64 1 ~f:(fun _ -> Intnb.native_uzext t)
      |> Hash.State.Gen.fini

    let cmp (t0:t) (t1:t) =
      (* Unsigned comparison via sign bit inversion. *)
      let t0' = Stdlib.(t0 lxor min_int) in
      let t1' = Stdlib.(t1 lxor min_int) in
      match Stdlib.(t0' < t1'), Stdlib.(t0 = t1) with
      | true, _ -> Cmp.Lt
      | false, true -> Cmp.Eq
      | false, false -> Cmp.Gt

    let zero = 0

    let one = 1

    let to_string ?(sign=Fmt.sign_default) ?(alt=Fmt.alt_default) ?(zpad=Fmt.zpad_default)
      ?(width=Fmt.width_default) ?(radix=Fmt.radix_default) ?(pretty=Fmt.pretty_default) t =
      let rec fn accum ndigits t = begin
        match Stdlib.(t = 0) && Stdlib.(not zpad || (ndigits >= width)) with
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
              (Stdlib.String.get "0123456789abcdef" (Intnb.native_urem t divisor))) in
            let t' = Intnb.native_udiv t divisor in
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

  (* Unsigned comparison via sign bit inversion, which is much faster than deriving the comparison
   * operators from [cmp]. Unlike values re-exported by functors, these are known functions, so
   * callers in other modules call (or inline) them directly. *)
  module NativeCmp = struct
    let cmp = U.cmp

    let ( >= ) (t0:t) (t1:t) =
      Stdlib.((t0 lxor min_int) >= (t1 lxor min_int))

    let ( <= ) (t0:t) (t1:t) =
      Stdlib.((t0 lxor min_int) <= (t1 lxor min_int))

    let ( = ) (t0:t) (t1:t) =
      Stdlib.(t0 = t1)

    let ( > ) (t0:t) (t1:t) =
      Stdlib.((t0 lxor min_int) > (t1 lxor min_int))

    let ( < ) (t0:t) (t1:t) =
      Stdlib.((t0 lxor min_int) < (t1 lxor min_int))

    let ( <> ) (t0:t) (t1:t) =
      Stdlib.(t0 <> t1)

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
    | "0" :: _ -> Stdlib.int_of_string s (* Has 0x prefix. *)
    | _ -> begin
        (* Prefix with "0u" so that the string is interpreted as unsigned. *)
        Stdlib.int_of_string ("0u" ^ s)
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
                let significand =
                  Int64.(to_int (logor c10_0000_0000_0000 (logand bits cf_ffff_ffff_ffff))) in
                match Stdlib.(exponent < 52), Stdlib.(exponent < (52 + Sys.int_size)) with
                | true, _ -> Stdlib.(significand lsr (52 - exponent))
                | false, true -> Stdlib.(significand lsl (exponent - 52))
                | false, false -> zero
              end
          end
      end
    | FP_subnormal
    | FP_zero
    | FP_infinite -> zero
    | FP_nan -> halt "Not a number"

  let to_real t =
    Intnb.native_uto_real t

  let trunc_of_u64 u =
    Int64.to_int u

  let extend_to_u64 t =
    Intnb.native_uzext t

  let narrow_of_u64_opt u =
    match Stdlib.(Int64.compare u 0L < 0) with
    | true -> None
    | false -> Some (Int64.to_int u)

  let narrow_of_u64_hlt u =
    match narrow_of_u64_opt u with
    | None -> halt "Lossy conversion"
    | Some t -> t

  let trunc_of_i64 = trunc_of_u64
  let extend_to_i64 = extend_to_u64
  let narrow_of_i64_opt = narrow_of_u64_opt
  let narrow_of_i64_hlt = narrow_of_u64_hlt

  let bits_of_sint x =
    x

  let bits_to_sint t =
    t

  let like_of_sint_opt x =
    match Stdlib.(x < 0) with
    | true -> None
    | false -> Some x

  let like_to_sint_opt t =
    match Stdlib.(t < 0) with
    | true -> None
    | false -> Some t

  let like_of_sint_hlt x =
    match like_of_sint_opt x with
    | None -> halt "Lossy conversion"
    | Some t -> t

  let like_to_sint_hlt t =
    match like_to_sint_opt t with
    | None -> halt "Lossy conversion"
    | Some x -> x

  let extend_of_int x =
    x

  let trunc_to_int t =
    t

  let narrow_to_int_opt t =
    match Stdlib.(t < 0) with
    | true -> None
    | false -> Some t

  let narrow_to_int_hlt t =
    match narrow_to_int_opt t with
    | None -> halt "Lossy conversion"
    | Some x -> x

  let min_value = zero

  let max_value = (-1)

  let succ t =
    Stdlib.(t + 1)

  let pred t =
    Stdlib.(t - 1)

  let bit_and t0 t1 =
    Stdlib.(t0 land t1)

  let bit_or t0 t1 =
    Stdlib.(t0 lor t1)

  let bit_xor t0 t1 =
    Stdlib.(t0 lxor t1)

  let bit_not t =
    Stdlib.lnot t

  let bit_sl ~shift t =
    Stdlib.(t lsl shift)

  let bit_sr ~shift t =
    Stdlib.(t lsr shift)

  let ( + ) t0 t1 =
    Stdlib.(t0 + t1)

  let ( - ) t0 t1 =
    Stdlib.(t0 - t1)

  let ( * ) t0 t1 =
    Stdlib.(t0 * t1)

  let ( / ) t0 t1 =
    Intnb.native_udiv t0 t1

  let ( % ) t0 t1 =
    Intnb.native_urem t0 t1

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
    Stdlib.((to_real t0) /. (to_real t1))

  let bit_pop = Intnb.native_bit_pop
  let bit_clz = Intnb.native_bit_clz
  let bit_ctz = Intnb.native_bit_ctz

  module V = struct
    type nonrec t = t

    let bit_length = Sys.int_size

    let cmp = cmp
    let zero = zero
    let one = one
    let of_uns t = t
    let ( + ) = ( + )
    let ( - ) = ( - )
    let bit_and = bit_and
    let bit_sl = bit_sl
    let bit_clz = bit_clz
  end
  include Intnb.MakeDerived(V)

  (* Restore the native comparison functions shadowed by [Intnb.MakeDerived]. *)
  include NativeCmp

  let narrow_of_signed x =
    x

  let narrow_of_unsigned u =
    u

  let widen t =
    t
end
include T

module UZ = Convert.Make_nbU_wZ(T)(Zint)
let trunc_of_zint = UZ.trunc_of_x
let extend_to_zint = UZ.extend_to_x
let narrow_of_zint_opt = UZ.narrow_of_x_opt
let narrow_of_zint_hlt = UZ.narrow_of_x_hlt

module UN = Convert.Make_nbU_wN(T)(Nat)
let trunc_of_nat = UN.trunc_of_u
let extend_to_nat = UN.extend_to_u
let narrow_of_nat_opt = UN.narrow_of_u_opt
let narrow_of_nat_hlt = UN.narrow_of_u_hlt

module UX512 = Convert.Make_nbU_wX(T)(I512)
let trunc_of_i512 = UX512.trunc_of_x
let extend_to_i512 = UX512.extend_to_x
let narrow_of_i512_opt = UX512.narrow_of_x_opt
let narrow_of_i512_hlt = UX512.narrow_of_x_hlt

module UU512 = Convert.Make_nbU_wU(T)(U512)
let trunc_of_u512 = UU512.trunc_of_u
let extend_to_u512 = UU512.extend_to_u
let narrow_of_u512_opt = UU512.narrow_of_u_opt
let narrow_of_u512_hlt = UU512.narrow_of_u_hlt

module UX256 = Convert.Make_nbU_wX(T)(I256)
let trunc_of_i256 = UX256.trunc_of_x
let extend_to_i256 = UX256.extend_to_x
let narrow_of_i256_opt = UX256.narrow_of_x_opt
let narrow_of_i256_hlt = UX256.narrow_of_x_hlt

module UU256 = Convert.Make_nbU_wU(T)(U256)
let trunc_of_u256 = UU256.trunc_of_u
let extend_to_u256 = UU256.extend_to_u
let narrow_of_u256_opt = UU256.narrow_of_u_opt
let narrow_of_u256_hlt = UU256.narrow_of_u_hlt

module UX128 = Convert.Make_nbU_wX(T)(I128)
let trunc_of_i128 = UX128.trunc_of_x
let extend_to_i128 = UX128.extend_to_x
let narrow_of_i128_opt = UX128.narrow_of_x_opt
let narrow_of_i128_hlt = UX128.narrow_of_x_hlt

module UU128 = Convert.Make_nbU_wU(T)(U128)
let trunc_of_u128 = UU128.trunc_of_u
let extend_to_u128 = UU128.extend_to_u
let narrow_of_u128_opt = UU128.narrow_of_u_opt
let narrow_of_u128_hlt = UU128.narrow_of_u_hlt
