type t = {
  completion: Ioring.completion;
  buffer: Stdlib.Bytes.t;
}

let default_n = 1024

(* read(fd, buf, count) — fd last, reversed from syscall. *)
let submit ?offset ?n ?buf fd =
  let n, buffer = match n with
    | None -> begin
        match buf with
        | None -> default_n, Stdlib.Bytes.create default_n
        | Some b -> Stdlib.Bytes.length b, b
      end
    | Some n -> begin
        match buf with
        | None -> n, Stdlib.Bytes.create n
        | Some b -> min n (Stdlib.Bytes.length b), b
      end
  in
  match Ioring.submit (Ioring.Read { fd; n; offset }) with
  | Error e -> Error e
  | Ok completion -> Ok { completion; buffer }

let submit_hlt ?offset ?n ?buf fd =
  match submit ?offset ?n ?buf fd with
  | Ok t -> t
  | Error errno -> failwith (Printf.sprintf "Linux.Read.submit_hlt: errno %d" errno)

let complete { completion; buffer } =
  match Ioring.read_complete buffer completion with
  | Error e -> Error e
  | Ok n_read -> Ok (buffer, n_read)

let complete_hlt t =
  match complete t with
  | Ok result -> result
  | Error errno -> failwith (Printf.sprintf "Linux.Read.complete_hlt: errno %d" errno)
