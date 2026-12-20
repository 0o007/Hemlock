type t = Ioring.completion

(* close(fd) — fd is the only parameter. *)
let submit fd =
  Ioring.submit (Ioring.Close { fd })

let submit_hlt fd =
  match submit fd with
  | Ok t -> t
  | Error errno -> failwith (Printf.sprintf "Linux.Close.submit_hlt: errno %d" errno)

let complete t =
  match Ioring.complete t with
  | Ok _ -> Ok ()
  | Error _ as e -> e

let complete_hlt t =
  match complete t with
  | Ok () -> ()
  | Error errno -> failwith (Printf.sprintf "Linux.Close.complete_hlt: errno %d" errno)
