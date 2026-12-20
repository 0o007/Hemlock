open RudimentsFunctions
open ConvertIntf

let all_ones = 0xffff_ffff_ffff_ffffL

module Make_wI_wZ (T : IntwIntf.SFI) (Z : IntwIntf.SVI) : IX with type t := T.t with type x := Z.t
= struct
  let z_get_extend i x =
    match Stdlib.(i < (Z.word_length x)), Z.is_negative x with
    | true, _ -> Z.get i x
    | false, false -> 0L
    | false, true -> all_ones

  let trunc_of_x x =
    T.init ~f:(fun i -> z_get_extend i x)

  let extend_to_x t =
    Z.init T.word_length ~f:(fun i -> T.get i t)

  let narrow_of_x_opt x =
    let t = trunc_of_x x in
    match Z.(x = (extend_to_x t)) with
    | false -> None
    | true -> Some t

  let narrow_of_x_hlt x =
    match narrow_of_x_opt x with
    | None -> halt "Lossy conversion"
    | Some t -> t
end

module Make_wI_wN (T : IntwIntf.SFI) (N : IntwIntf.SVU) : IU with type t := T.t with type u := N.t
= struct
  let t_get_zpad i t =
    match Stdlib.(i < T.word_length) with
    | true -> T.get i t
    | false -> 0L

  let n_get_zpad i u =
    match Stdlib.(i < (N.word_length u)) with
    | true -> N.get i u
    | false -> 0L

  let trunc_of_u u =
    T.init ~f:(fun i -> n_get_zpad i u)

  let narrow_of_u_opt u =
    let lsb = N.(bit_and (pred (bit_sl ~shift:Stdlib.(pred (T.word_length * 64)) one)) u) in
    match N.(u = lsb) with
    | false -> None
    | true -> Some (T.init ~f:(fun i -> n_get_zpad i u))

  let widen_to_u_opt t =
    match T.(t < zero) with
    | true -> None
    | false -> Some (N.init (Stdlib.succ T.word_length) ~f:(fun i -> t_get_zpad i t))

  let narrow_of_u_hlt u =
    match narrow_of_u_opt u with
    | None -> halt "Lossy conversion"
    | Some t -> t

  let widen_to_u_hlt t =
    match widen_to_u_opt t with
    | None -> halt "Lossy conversion"
    | Some u -> u
end

module Make_wU_wZ (T : IntwIntf.SFU) (Z : IntwIntf.SVI) : UX with type t := T.t with type x := Z.t
= struct
  let t_get_zpad i t =
    match Stdlib.(i < T.word_length) with
    | true -> T.get i t
    | false -> 0L

  let z_get_extend i x =
    match Stdlib.(i < (Z.word_length x)), Z.is_negative x with
    | true, _ -> Z.get i x
    | false, false -> 0L
    | false, true -> all_ones

  let trunc_of_x x =
    T.init ~f:(fun i -> z_get_extend i x)

  let extend_to_x t =
    Z.init (Stdlib.succ T.word_length) ~f:(fun i -> t_get_zpad i t)

  let narrow_of_x_opt x =
    let t = trunc_of_x x in
    match Z.(x = (extend_to_x t)) with
    | false -> None
    | true -> Some (trunc_of_x x)

  let narrow_of_x_hlt x =
    match narrow_of_x_opt x with
    | None -> halt "Lossy conversion"
    | Some t -> t
end

module Make_wU_wN (T : IntwIntf.SFU) (N : IntwIntf.SVU) : UU with type t := T.t with type u := N.t
= struct
  let n_get_zpad i u =
    match Stdlib.(i < (N.word_length u)) with
    | true -> N.get i u
    | false -> 0L

  let lsb_of_u u =
    N.(bit_and (pred (bit_sl ~shift:Stdlib.(T.word_length * 64) one)) u)

  let narrow_of_u_opt u =
    let lsb = lsb_of_u u in
    match N.(u = lsb) with
    | false -> None
    | true -> Some (T.init ~f:(fun i -> n_get_zpad i u))

  let narrow_of_u_hlt u =
    match narrow_of_u_opt u with
    | None -> halt "Lossy conversion"
    | Some t -> t

  let trunc_of_u u =
    T.init ~f:(fun i -> n_get_zpad i u)

  let extend_to_u t =
    N.init T.word_length ~f:(fun i -> T.get i t)
end

module Make_wI_wX (T : IntwIntf.SFI) (X : IntwIntf.SFI) : IX with type t := T.t with type x := X.t
= struct
  let trunc_of_x x =
    T.init ~f:(fun i -> X.get i x)

  let extend_to_x t =
    let ws = match T.is_negative t with
      | true -> all_ones
      | false -> 0L
    in
    X.init ~f:(fun i ->
      match Stdlib.(i < T.word_length) with
      | true -> T.get i t
      | false -> ws
    )

  let narrow_of_x_opt x =
    let t = trunc_of_x x in
    match X.(x = (extend_to_x t)) with
    | false -> None
    | true -> Some t

  let narrow_of_x_hlt x =
    match narrow_of_x_opt x with
    | None -> halt "Lossy conversion"
    | Some t -> t
end

module Make_wI_wU (T : IntwIntf.SFI) (U : IntwIntf.SFU) : IU with type t := T.t with type u := U.t
= struct
  let trunc_of_u u =
    T.init ~f:(fun i -> U.get i u)

  let narrow_of_u_opt u =
    let lsb = U.(bit_and (pred (bit_sl ~shift:Stdlib.(pred (T.word_length * 64)) one)) u) in
    match U.(u = lsb) with
    | false -> None
    | true -> Some (T.init ~f:(fun i -> U.get i u))

  let widen_to_u_opt t =
    match T.(t < zero) with
    | true -> None
    | false ->
      Some (
        U.init ~f:(fun i ->
          match Stdlib.(i < T.word_length) with
          | true -> T.get i t
          | false -> 0L
        )
      )

  let narrow_of_u_hlt u =
    match narrow_of_u_opt u with
    | None -> halt "Lossy conversion"
    | Some t -> t

  let widen_to_u_hlt t =
    match widen_to_u_opt t with
    | None -> halt "Lossy conversion"
    | Some u -> u
end

module Make_wU_wX (T : IntwIntf.SFU) (X : IntwIntf.SFI) : UX with type t := T.t with type x := X.t
= struct
  let trunc_of_x x =
    T.init ~f:(fun i -> X.get i x)

  let extend_to_x t =
    X.init ~f:(fun i ->
      match Stdlib.(i < T.word_length) with
      | true -> T.get i t
      | false -> 0L
    )

  let narrow_of_x_opt x =
    let t = trunc_of_x x in
    match X.(x = (extend_to_x t)) with
    | false -> None
    | true -> Some (trunc_of_x x)

  let narrow_of_x_hlt x =
    match narrow_of_x_opt x with
    | None -> halt "Lossy conversion"
    | Some t -> t
end

module Make_wU_wU (T : IntwIntf.SFU) (U : IntwIntf.SFU) : UU with type t := T.t with type u := U.t
= struct
  let lsb_of_u u =
    U.(bit_and (pred (bit_sl ~shift:Stdlib.(T.word_length * 64) one)) u)

  let narrow_of_u_opt u =
    let lsb = lsb_of_u u in
    match U.(u = lsb) with
    | false -> None
    | true -> Some (T.init ~f:(fun i -> U.get i u))

  let narrow_of_u_hlt u =
    match narrow_of_u_opt u with
    | None -> halt "Lossy conversion"
    | Some t -> t

  let trunc_of_u u =
    T.init ~f:(fun i -> U.get i u)

  let extend_to_u t =
    U.init ~f:(fun i ->
      match Stdlib.(i < T.word_length) with
      | true -> T.get i t
      | false -> 0L
    )
end

module Make_wU_wI (T : IntwIntf.SFU) (X : IntwIntf.SFU) : UI with type t := T.t with type x := X.t
= struct
  let bits_of_x x =
    T.init ~f:(fun i -> X.get i x)

  let bits_to_x t =
    X.init ~f:(fun i -> T.get i t)

  let like_of_x_opt x =
    match X.(x < zero) with
    | true -> None
    | false -> Some (bits_of_x x)

  let like_to_x_opt t =
    let x = bits_to_x t in
    match X.(x < zero) with
    | true -> None
    | false -> Some x

  let like_of_x_hlt x =
    match like_of_x_opt x with
    | None -> halt "Lossy conversion"
    | Some t -> t

  let like_to_x_hlt t =
    match like_to_x_opt t with
    | None -> halt "Lossy conversion"
    | Some x -> x
end

module Make_nbI (T : IntnbIntf.SI) : Nb with type t := T.t = struct
  let trunc_of_sint x =
    T.narrow_of_unsigned x

  let extend_to_sint t =
    T.widen t

  let narrow_of_sint_opt x =
    let t = trunc_of_sint x in
    let x' = extend_to_sint t in
    match Stdlib.(x' = x) with
    | false -> None
    | true -> Some t

  let narrow_of_sint_hlt x =
    match narrow_of_sint_opt x with
    | None -> halt "Lossy conversion"
    | Some t -> t

  let kv x =
    T.narrow_of_signed x

  let trunc_of_uns x =
    T.narrow_of_unsigned x

  let extend_to_uns t =
    extend_to_sint t

  let narrow_of_uns_opt x =
    let t = trunc_of_uns x in
    let x' = extend_to_uns t in
    match Stdlib.(x' = x) with
    | false -> None
    | true -> Some t

  let narrow_of_uns_hlt x =
    match narrow_of_uns_opt x with
    | None -> halt "Lossy conversion"
    | Some t -> t
end

module Make_nbU (T : IntnbIntf.SU) : Nb with type t := T.t = struct
  let trunc_of_sint x =
    T.narrow_of_unsigned x

  let extend_to_sint t =
    T.widen t

  let narrow_of_sint_opt x =
    let t = trunc_of_sint x in
    let x' = extend_to_sint t in
    match Stdlib.(x' = x) with
    | false -> None
    | true -> Some t

  let narrow_of_sint_hlt x =
    match narrow_of_sint_opt x with
    | None -> halt "Lossy conversion"
    | Some t -> t

  let kv x =
    T.narrow_of_unsigned x

  let trunc_of_uns x =
    T.narrow_of_unsigned x

  let extend_to_uns t =
    extend_to_sint t

  let narrow_of_uns_opt x =
    let t = trunc_of_uns x in
    let x' = extend_to_uns t in
    match Stdlib.(x' = x) with
    | false -> None
    | true -> Some t

  let narrow_of_uns_hlt x =
    match narrow_of_uns_opt x with
    | None -> halt "Lossy conversion"
    | Some t -> t
end

(* Word-bridged conversions between integer types no wider than 64 bits and multi-word integer
 * types. *)

module Make_wbI_wZ (T : IW) (Z : IntwIntf.SVI) : IX with type t := T.t with type x := Z.t
= struct
  let trunc_of_x x =
    T.trunc_of_word (Z.to_u64 x)

  let extend_to_x t =
    Z.init 1 ~f:(fun _ -> T.extend_to_word t)

  let narrow_of_x_opt x =
    let t = trunc_of_x x in
    match Z.(x = (extend_to_x t)) with
    | false -> None
    | true -> Some t

  let narrow_of_x_hlt x =
    match narrow_of_x_opt x with
    | None -> halt "Lossy conversion"
    | Some t -> t
end

module Make_wbI_wN (T : IW) (N : IntwIntf.SVU) : IU with type t := T.t with type u := N.t
= struct
  let trunc_of_u u =
    T.trunc_of_word (N.to_u64 u)

  let narrow_of_u_opt u =
    let lsb = N.(bit_and (pred (bit_sl ~shift:(Stdlib.pred T.(bit_pop (bit_not zero))) one)) u) in
    match N.(u = lsb) with
    | false -> None
    | true -> Some (trunc_of_u u)

  let widen_to_u_opt t =
    match T.(t < zero) with
    | true -> None
    | false -> Some (N.of_u64 (T.extend_to_word t))

  let narrow_of_u_hlt u =
    match narrow_of_u_opt u with
    | None -> halt "Lossy conversion"
    | Some t -> t

  let widen_to_u_hlt t =
    match widen_to_u_opt t with
    | None -> halt "Lossy conversion"
    | Some u -> u
end

module Make_wbU_wZ (T : IW) (Z : IntwIntf.SVI) : UX with type t := T.t with type x := Z.t
= struct
  let trunc_of_x x =
    T.trunc_of_word (Z.to_u64 x)

  let extend_to_x t =
    Z.init 1 ~f:(fun _ -> T.extend_to_word t)

  let narrow_of_x_opt x =
    let t = trunc_of_x x in
    match Z.(x = (extend_to_x t)) with
    | false -> None
    | true -> Some (trunc_of_x x)

  let narrow_of_x_hlt x =
    match narrow_of_x_opt x with
    | None -> halt "Lossy conversion"
    | Some t -> t
end

module Make_wbU_wN (T : IW) (N : IntwIntf.SVU) : UU with type t := T.t with type u := N.t
= struct
  let lsb_of_u u =
    N.(bit_and (pred (bit_sl ~shift:T.(bit_pop max_value) one)) u)

  let narrow_of_u_opt u =
    let lsb = lsb_of_u u in
    match N.(u = lsb) with
    | false -> None
    | true -> Some (T.trunc_of_word (N.to_u64 u))

  let narrow_of_u_hlt u =
    match narrow_of_u_opt u with
    | None -> halt "Lossy conversion"
    | Some t -> t

  let trunc_of_u u =
    T.trunc_of_word (N.to_u64 u)

  let extend_to_u t =
    N.init 1 ~f:(fun _ -> T.extend_to_word t)
end

module Make_wbI_wX (T : IW) (X : IntwIntf.SFI) : IX with type t := T.t with type x := X.t
= struct
  let trunc_of_x x =
    T.trunc_of_word (X.to_u64 x)

  let extend_to_x t =
    let ws = match T.is_negative t with
      | true -> all_ones
      | false -> 0L
    in
    X.init ~f:(fun i ->
      match i with
      | 0 -> T.extend_to_word t
      | _ -> ws
    )

  let narrow_of_x_opt x =
    let t = trunc_of_x x in
    match X.(x = (extend_to_x t)) with
    | false -> None
    | true -> Some t

  let narrow_of_x_hlt x =
    match narrow_of_x_opt x with
    | None -> halt "Lossy conversion"
    | Some t -> t
end

module Make_wbI_wU (T : IW) (U : IntwIntf.SFU) : IU with type t := T.t with type u := U.t
= struct
  let trunc_of_u u =
    T.trunc_of_word (U.to_u64 u)

  let narrow_of_u_opt u =
    let lsb = U.(bit_and (pred (bit_sl ~shift:(Stdlib.pred T.(bit_pop (bit_not zero))) one)) u) in
    match U.(u = lsb) with
    | false -> None
    | true -> Some (trunc_of_u u)

  let widen_to_u_opt t =
    match T.(t < zero) with
    | true -> None
    | false -> Some (U.of_u64 (T.extend_to_word t))

  let narrow_of_u_hlt u =
    match narrow_of_u_opt u with
    | None -> halt "Lossy conversion"
    | Some t -> t

  let widen_to_u_hlt t =
    match widen_to_u_opt t with
    | None -> halt "Lossy conversion"
    | Some u -> u
end

module Make_wbU_wX (T : IW) (X : IntwIntf.SFI) : UX with type t := T.t with type x := X.t
= struct
  let trunc_of_x x =
    T.trunc_of_word (X.to_u64 x)

  let extend_to_x t =
    X.init ~f:(fun i ->
      match i with
      | 0 -> T.extend_to_word t
      | _ -> 0L
    )

  let narrow_of_x_opt x =
    let t = trunc_of_x x in
    match X.(x = (extend_to_x t)) with
    | false -> None
    | true -> Some (trunc_of_x x)

  let narrow_of_x_hlt x =
    match narrow_of_x_opt x with
    | None -> halt "Lossy conversion"
    | Some t -> t
end

module Make_wbU_wU (T : IW) (U : IntwIntf.SFU) : UU with type t := T.t with type u := U.t
= struct
  let lsb_of_u u =
    U.(bit_and (pred (bit_sl ~shift:T.(bit_pop max_value) one)) u)

  let narrow_of_u_opt u =
    let lsb = lsb_of_u u in
    match U.(u = lsb) with
    | false -> None
    | true -> Some (T.trunc_of_word (U.to_u64 u))

  let narrow_of_u_hlt u =
    match narrow_of_u_opt u with
    | None -> halt "Lossy conversion"
    | Some t -> t

  let trunc_of_u u =
    T.trunc_of_word (U.to_u64 u)

  let extend_to_u t =
    U.init ~f:(fun i ->
      match i with
      | 0 -> T.extend_to_word t
      | _ -> 0L
    )
end

(* Word bridges for integer types based on the native integer type. *)

module WI (T : IntnbIntf.SI) : IW with type t = T.t = struct
  include T

  let trunc_of_word w =
    T.narrow_of_unsigned (Int64.to_int w)

  let extend_to_word t =
    Int64.of_int (T.widen t)
end

module WU (T : IntnbIntf.SU) : IW with type t = T.t = struct
  include T

  let trunc_of_word w =
    T.narrow_of_unsigned (Int64.to_int w)

  let extend_to_word t =
    (* Zero-extend. *)
    Int64.(logand (of_int (T.widen t)) max_int)
end

module Make_nbI_wZ (T : IntnbIntf.SI) (Z : IntwIntf.SVI) = Make_wbI_wZ(WI(T))(Z)
module Make_nbI_wN (T : IntnbIntf.SI) (N : IntwIntf.SVU) = Make_wbI_wN(WI(T))(N)
module Make_nbU_wZ (T : IntnbIntf.SU) (Z : IntwIntf.SVI) = Make_wbU_wZ(WU(T))(Z)
module Make_nbU_wN (T : IntnbIntf.SU) (N : IntwIntf.SVU) = Make_wbU_wN(WU(T))(N)
module Make_nbI_wX (T : IntnbIntf.SI) (X : IntwIntf.SFI) = Make_wbI_wX(WI(T))(X)
module Make_nbI_wU (T : IntnbIntf.SI) (U : IntwIntf.SFU) = Make_wbI_wU(WI(T))(U)
module Make_nbU_wX (T : IntnbIntf.SU) (X : IntwIntf.SFI) = Make_wbU_wX(WU(T))(X)
module Make_nbU_wU (T : IntnbIntf.SU) (U : IntwIntf.SFU) = Make_wbU_wU(WU(T))(U)

module Make_nbI_nbX (T : IntnbIntf.SI) (X : IntnbIntf.SI) : IX with type t := T.t with type x := X.t
= struct
  let trunc_of_x x =
    T.narrow_of_signed (X.widen x)

  let extend_to_x t =
    X.narrow_of_signed (T.widen t)

  let narrow_of_x_opt x =
    let t = trunc_of_x x in
    let x' = (extend_to_x t) in
    match X.(x = x') with
    | false -> None
    | true -> Some t

  let narrow_of_x_hlt x =
    match narrow_of_x_opt x with
    | None -> halt "Lossy conversion"
    | Some t -> t
end

module Make_nbI_nbU (T : IntnbIntf.SI) (U : IntnbIntf.SU) : IU with type t := T.t with type u := U.t
= struct
  let trunc_of_u u =
    T.narrow_of_unsigned (U.widen u)

  let narrow_of_u_opt u =
    match Stdlib.((U.widen u) > T.(widen max_value)) with
    | true -> None
    | false -> Some (trunc_of_u u)

  let widen_to_u_opt t =
    match T.(t < zero) with
    | true -> None
    | false -> Some (U.narrow_of_signed (T.widen t))

  let narrow_of_u_hlt u =
    match narrow_of_u_opt u with
    | None -> halt "Lossy conversion"
    | Some t -> t

  let widen_to_u_hlt t =
    match widen_to_u_opt t with
    | None -> halt "Lossy conversion"
    | Some u -> u
end

module Make_nbU_nbX (T : IntnbIntf.SU) (X : IntnbIntf.SI) : UX with type t := T.t with type x := X.t
= struct
  let trunc_of_x x =
    T.narrow_of_signed (X.widen x)

  let extend_to_x t =
    X.narrow_of_unsigned (T.widen t)

  let narrow_of_x_opt x =
    let t = trunc_of_x x in
    let x' = (extend_to_x t) in
    match X.(x = x') with
    | false -> None
    | true -> Some t

  let narrow_of_x_hlt x =
    match narrow_of_x_opt x with
    | None -> halt "Lossy conversion"
    | Some t -> t
end

module Make_nbU_nbU (T : IntnbIntf.SU) (U : IntnbIntf.SU) : UU with type t := T.t with type u := U.t
= struct
  let trunc_of_u u =
    T.narrow_of_unsigned (U.widen u)

  let extend_to_u t =
    U.narrow_of_unsigned (T.widen t)

  let narrow_of_u_opt u =
    let t = trunc_of_u u in
    match U.(u = (extend_to_u t)) with
    | false -> None
    | true -> Some t

  let narrow_of_u_hlt u =
    match narrow_of_u_opt u with
    | None -> halt "Lossy conversion"
    | Some t -> t
end

module Make_nbU_nbI (T : IntnbIntf.SU) (X : IntnbIntf.SU) : UI with type t := T.t with type x := X.t
= struct
  let bits_of_x x =
    T.narrow_of_signed (X.widen x)

  let bits_to_x t =
    X.narrow_of_unsigned (T.widen t)

  let like_of_x_opt x =
    match X.(x < zero) with
    | true -> None
    | false -> Some (bits_of_x x)

  let like_to_x_opt t =
    let x = bits_to_x t in
    match X.(x < zero) with
    | true -> None
    | false -> Some x

  let like_of_x_hlt x =
    match like_of_x_opt x with
    | None -> halt "Lossy conversion"
    | Some t -> t

  let like_to_x_hlt t =
    match like_to_x_opt t with
    | None -> halt "Lossy conversion"
    | Some x -> x
end
