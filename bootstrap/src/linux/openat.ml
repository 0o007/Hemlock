module Flag = struct
  (* Modifications to this type must be reflected in uring.c's flags_of_hemlock_openat_flag[]. *)
  type t =
    | R_O
    | W
    | W_A
    | W_AO
    | W_C
    | W_O
    | RW
    | RW_A
    | RW_AO
    | RW_C
    | RW_O

  let to_int = function
    | R_O   -> 0
    | W     -> 1
    | W_A   -> 2
    | W_AO  -> 3
    | W_C   -> 4
    | W_O   -> 5
    | RW    -> 6
    | RW_A  -> 7
    | RW_AO -> 8
    | RW_C  -> 9
    | RW_O  -> 10
end

type t = Ioring.completion

(* openat(dirfd, path, flags, mode) — optionals before mandatory path, fd last. *)
let submit ?(flags=Flag.R_O) ?(mode=0o660) ?dir path =
  Ioring.submit (Ioring.Openat {
    dirfd = dir;
    path;
    flags = Flag.to_int flags;
    mode;
  })

let submit_hlt ?flags ?mode ?dir path =
  match submit ?flags ?mode ?dir path with
  | Ok t -> t
  | Error errno -> failwith (Printf.sprintf "Linux.Openat.submit_hlt: errno %d" errno)

let complete t =
  Ioring.complete t

let complete_hlt t =
  match complete t with
  | Ok fd -> fd
  | Error errno -> failwith (Printf.sprintf "Linux.Openat.complete_hlt: errno %d" errno)
