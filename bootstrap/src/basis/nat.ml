open RudimentsFunctions

module T = struct
  type t = int64 Stdlib.Array.t
  let min_word_length = 0
  let max_word_length = 0x400_0000_0000_0000 (* 2**64 bits. *)
  let init n ~f =
    Stdlib.Array.init (Stdlib.Int64.to_int n) (fun i -> f (Stdlib.Int64.of_int i))
  let word_length t =
    Stdlib.Int64.of_int (Stdlib.Array.length t)
  let get i t =
    Stdlib.Array.get t (Stdlib.Int64.to_int i)
end
include T
include Intw.MakeVU(T)

let ( - ) t0 t1 =
  match t0 < t1 with
  | true -> halt "Undefined result"
  | false -> t0 - t1

let pred t =
  t - one

let get_extend i t =
  let l = Stdlib.Int64.of_int (Stdlib.Array.length t) in
  match Stdlib.((Int64.unsigned_compare i l) < 0) with
  | false -> 0
  | true -> get i t

let bits_of_zint z =
  init (Zint.word_length z) ~f:(fun i -> Zint.get i z)

let bits_to_zint t =
  Zint.init (word_length t) ~f:(fun i -> get i t)

let like_of_zint_opt z =
  match Zint.is_negative z with
  | true -> None
  | false -> Some (bits_of_zint z)

let like_of_zint_hlt z =
  match like_of_zint_opt z with
  | None -> halt "Lossy conversion"
  | Some t -> t

let like_to_zint_hlt t =
  Zint.init (Stdlib.Int64.succ (word_length t)) ~f:(fun i -> get_extend i t)

let like_to_zint_opt t =
  Some (like_to_zint_hlt t)

let k_0 = of_uns 0x0
let k_1 = of_uns 0x1
let k_2 = of_uns 0x2
let k_3 = of_uns 0x3
let k_4 = of_uns 0x4
let k_5 = of_uns 0x5
let k_6 = of_uns 0x6
let k_7 = of_uns 0x7
let k_8 = of_uns 0x8
let k_9 = of_uns 0x9
let k_a = of_uns 0xa
let k_b = of_uns 0xb
let k_c = of_uns 0xc
let k_d = of_uns 0xd
let k_e = of_uns 0xe
let k_f = of_uns 0xf
let k_g = of_uns 0x10
