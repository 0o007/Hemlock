open RudimentsInt0
open RudimentsFunctions

module T = struct
  module U = struct
    type t = sint

    let hash_fold t state =
      Hash.State.Gen.init state
      |> Hash.State.Gen.fold_u64 1 ~f:(fun _ -> Int64.of_int t)
      |> Hash.State.Gen.fini

    let cmp (t0:t) (t1:t) =
      match Stdlib.(t0 < t1), Stdlib.(t0 = t1) with
      | true, _ -> Cmp.Lt
      | false, true -> Cmp.Eq
      | false, false -> Cmp.Gt

    let zero = 0

    let one = 1

    let to_string ?(sign=Fmt.sign_default) ?(alt=Fmt.alt_default) ?(zpad=Fmt.zpad_default)
      ?(width=Fmt.width_default) ?(radix=Fmt.radix_default) ?(pretty=Fmt.pretty_default) t =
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
            ^ (match pretty with false -> "" | true -> "i")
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
            fn (digit :: (sep @ accum)) Stdlib.(succ ndigits) is_neg t'
          end
      end in
      (* The magnitude of [min_value] is not representable, but its negation is bitwise identical
       * to the unsigned magnitude, so digit extraction uses unsigned division. *)
      match Stdlib.(t < 0) with
      | false -> fn [] 0 false t
      | true -> fn [] 0 true (Stdlib.( ~- ) t)

    let fmt ?pad ?just ?sign ?alt ?zpad ?width ?radix ?pretty t formatter =
      Fmt.fmt ?pad ?just ?width (to_string ?sign ?alt ?zpad ?width ?radix ?pretty t) formatter

    let pp t formatter =
      fmt ~alt:true ~pretty:true t formatter
  end
  include U
  include Identifiable.Make(U)
  include Cmpable.MakeZero(U)

  (* Native comparison operators, which are much faster than those derived from [cmp]. Unlike values
   * re-exported by functors, these are known functions, so callers in other modules call (or
   * inline) them directly. *)
  module NativeCmp = struct
    let cmp = U.cmp

    let ( >= ) (t0:t) (t1:t) =
      Stdlib.(t0 >= t1)

    let ( <= ) (t0:t) (t1:t) =
      Stdlib.(t0 <= t1)

    let ( = ) (t0:t) (t1:t) =
      Stdlib.(t0 = t1)

    let ( > ) (t0:t) (t1:t) =
      Stdlib.(t0 > t1)

    let ( < ) (t0:t) (t1:t) =
      Stdlib.(t0 < t1)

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
    Stdlib.int_of_string s

  let of_real r =
    match Float.classify_float r with
    | FP_normal -> begin
        match Stdlib.(Float.(compare r (Stdlib.float_of_int Stdlib.min_int)) <= 0),
          Stdlib.(Float.(compare r (Stdlib.(~-. (float_of_int Stdlib.min_int)))) >= 0) with
        | true, _ -> Stdlib.min_int
        | false, false -> Stdlib.int_of_float r
        | _, true -> Stdlib.max_int
      end
    | FP_subnormal
    | FP_zero
    | FP_infinite -> zero
    | FP_nan -> halt "Not a number"

  let to_real t =
    Stdlib.float_of_int t

  let of_uns u =
    u

  let min_value = Stdlib.min_int

  let max_value = Stdlib.max_int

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
    Stdlib.(t asr shift)

  let ( + ) t0 t1 =
    Stdlib.(t0 + t1)

  let ( - ) t0 t1 =
    Stdlib.(t0 - t1)

  let ( * ) t0 t1 =
    Stdlib.(t0 * t1)

  let ( / ) t0 t1 =
    Stdlib.(t0 / t1)

  let ( % ) t0 t1 =
    Stdlib.(t0 mod t1)

  let ( ** ) t0 t1 =
    (* Decompose the exponent to limit algorithmic complexity. *)
    let neg, n = match t1 < 0 with
      | true -> true, Stdlib.( ~- ) t1
      | false -> false, t1
    in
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
    let r = fn 1 t0 n in
    match neg with
    | false -> r
    | true -> one / r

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
    let of_uns = of_uns
    let ( + ) = ( + )
    let ( - ) = ( - )
    let bit_and = bit_and
    let bit_sl = bit_sl
    let bit_clz = bit_clz
  end
  include Intnb.MakeDerived(V)

  (* Restore the native comparison functions shadowed by [Intnb.MakeDerived]. *)
  include NativeCmp

  let abs t =
    Stdlib.abs t

  let neg t =
    Stdlib.( ~- ) t

  let ( ~+ ) t =
    t

  let ( ~- ) t =
    neg t

  let neg_one = (-1)

  let kv k =
    k

  let extend_of_int x =
    x

  let trunc_to_int t =
    t

  let narrow_to_int_opt t =
    Some t

  let narrow_to_int_hlt t =
    t

  let trunc_of_i64 x =
    Int64.to_int x

  let extend_to_i64 t =
    Int64.of_int t

  let narrow_of_i64_opt x =
    let t = trunc_of_i64 x in
    match Stdlib.(Int64.compare (extend_to_i64 t) x = 0) with
    | false -> None
    | true -> Some t

  let narrow_of_i64_hlt x =
    match narrow_of_i64_opt x with
    | None -> halt "Lossy conversion"
    | Some t -> t

  let trunc_of_u64 u =
    Int64.to_int u

  let narrow_of_u64_opt u =
    let t = trunc_of_u64 u in
    match Stdlib.(t >= 0 && Int64.compare (Int64.of_int t) u = 0) with
    | false -> None
    | true -> Some t

  let widen_to_u64_opt t =
    match Stdlib.(t < 0) with
    | true -> None
    | false -> Some (Int64.of_int t)

  let narrow_of_u64_hlt u =
    match narrow_of_u64_opt u with
    | None -> halt "Lossy conversion"
    | Some t -> t

  let widen_to_u64_hlt t =
    match widen_to_u64_opt t with
    | None -> halt "Lossy conversion"
    | Some u -> u

  let narrow_of_signed x =
    x

  let narrow_of_unsigned u =
    u

  let widen t =
    t
end
include T

module IZ = Convert.Make_nbI_wZ(T)(Zint)
let trunc_of_zint = IZ.trunc_of_x
let extend_to_zint = IZ.extend_to_x
let narrow_of_zint_opt = IZ.narrow_of_x_opt
let narrow_of_zint_hlt = IZ.narrow_of_x_hlt

module IN = Convert.Make_nbI_wN(T)(Nat)
let trunc_of_nat = IN.trunc_of_u
let narrow_of_nat_opt = IN.narrow_of_u_opt
let widen_to_nat_opt = IN.widen_to_u_opt
let narrow_of_nat_hlt = IN.narrow_of_u_hlt
let widen_to_nat_hlt = IN.widen_to_u_hlt

module IX512 = Convert.Make_nbI_wX(T)(I512)
let trunc_of_i512 = IX512.trunc_of_x
let extend_to_i512 = IX512.extend_to_x
let narrow_of_i512_opt = IX512.narrow_of_x_opt
let narrow_of_i512_hlt = IX512.narrow_of_x_hlt

module IU512 = Convert.Make_nbI_wU(T)(U512)
let trunc_of_u512 = IU512.trunc_of_u
let narrow_of_u512_opt = IU512.narrow_of_u_opt
let widen_to_u512_opt = IU512.widen_to_u_opt
let narrow_of_u512_hlt = IU512.narrow_of_u_hlt
let widen_to_u512_hlt = IU512.widen_to_u_hlt

module IX256 = Convert.Make_nbI_wX(T)(I256)
let trunc_of_i256 = IX256.trunc_of_x
let extend_to_i256 = IX256.extend_to_x
let narrow_of_i256_opt = IX256.narrow_of_x_opt
let narrow_of_i256_hlt = IX256.narrow_of_x_hlt

module IU256 = Convert.Make_nbI_wU(T)(U256)
let trunc_of_u256 = IU256.trunc_of_u
let narrow_of_u256_opt = IU256.narrow_of_u_opt
let widen_to_u256_opt = IU256.widen_to_u_opt
let narrow_of_u256_hlt = IU256.narrow_of_u_hlt
let widen_to_u256_hlt = IU256.widen_to_u_hlt

module IX128 = Convert.Make_nbI_wX(T)(I128)
let trunc_of_i128 = IX128.trunc_of_x
let extend_to_i128 = IX128.extend_to_x
let narrow_of_i128_opt = IX128.narrow_of_x_opt
let narrow_of_i128_hlt = IX128.narrow_of_x_hlt

module IU128 = Convert.Make_nbI_wU(T)(U128)
let trunc_of_u128 = IU128.trunc_of_u
let narrow_of_u128_opt = IU128.narrow_of_u_opt
let widen_to_u128_opt = IU128.widen_to_u_opt
let narrow_of_u128_hlt = IU128.narrow_of_u_hlt
let widen_to_u128_hlt = IU128.widen_to_u_hlt
