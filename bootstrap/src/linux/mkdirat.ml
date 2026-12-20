external mkdirat_inner : int -> string -> int -> int = "hemlock_os_mkdirat_inner"

(* mkdirat(dirfd, path, mode) — path positional, fd last, reversed from syscall. *)
let mkdirat ?dir ?(mode=0o755) path =
  let dirfd = match dir with
    | None -> Fd.at_fdcwd
    | Some fd -> fd
  in
  match mkdirat_inner dirfd path mode with
  | 0 -> None
  | errno -> Some errno
