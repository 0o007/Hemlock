open RudimentsInt0
open RudimentsFunctions

module T = struct
  module U = struct
    type t = {w0: u64; w1: u64; w2: u64; w3: u64; w4: u64; w5: u64; w6: u64; w7: u64}
    let word_length = 8

    let init ~f =
      {w0=f 0; w1=f 1; w2=f 2; w3=f 3; w4=f 4; w5=f 5; w6=f 6; w7=f 7}

    let get i t =
      match i with
      | 0 -> t.w0
      | 1 -> t.w1
      | 2 -> t.w2
      | 3 -> t.w3
      | 4 -> t.w4
      | 5 -> t.w5
      | 6 -> t.w6
      | 7 -> t.w7
      | _ -> not_reached ()
  end
  include U
  include Intw.MakeFU(U)
end
include T

module UZ = Convert.Make_wU_wZ(T)(Zint)
let trunc_of_zint = UZ.trunc_of_x
let extend_to_zint = UZ.extend_to_x
let narrow_of_zint_opt = UZ.narrow_of_x_opt
let narrow_of_zint_hlt = UZ.narrow_of_x_hlt

module UN = Convert.Make_wU_wN(T)(Nat)
let trunc_of_nat = UN.trunc_of_u
let extend_to_nat = UN.extend_to_u
let narrow_of_nat_opt = UN.narrow_of_u_opt
let narrow_of_nat_hlt = UN.narrow_of_u_hlt

module UI512 = Convert.Make_wU_wI(T)(I512)
let bits_of_i512 = UI512.bits_of_x
let bits_to_i512 = UI512.bits_to_x
let like_of_i512_opt = UI512.like_of_x_opt
let like_to_i512_opt = UI512.like_to_x_opt
let like_of_i512_hlt = UI512.like_of_x_hlt
let like_to_i512_hlt = UI512.like_to_x_hlt
