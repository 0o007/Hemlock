type t = {
  completion: Ioring.completion;
  n: int;
}

(* write(fd, buf, count) — buf positional, fd last, reversed from syscall. *)
let submit ?offset buf fd =
  let n = Stdlib.Bytes.length buf in
  match Ioring.submit (Ioring.Write { fd; buf; offset }) with
  | Error e -> Error e
  | Ok completion -> Ok { completion; n }

let submit_hlt ?offset buf fd =
  match submit ?offset buf fd with
  | Ok t -> t
  | Error errno -> failwith (Printf.sprintf "Linux.Write.submit_hlt: errno %d" errno)

let complete { completion; _ } =
  Ioring.complete completion

let complete_hlt t =
  match complete t with
  | Ok n_written -> n_written
  | Error errno -> failwith (Printf.sprintf "Linux.Write.complete_hlt: errno %d" errno)
