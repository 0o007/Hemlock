(** Synchronous [mkdirat(2)]. *)

val mkdirat : ?dir:Fd.t -> ?mode:int -> string -> int option
(** [mkdirat ?dir ?mode path] creates a directory at [path] with [mode] (default [0o755]). If
    [path] is relative, [dir] is used as the starting directory ([AT_FDCWD] if omitted). Returns
    [None] on success or [Some errno] on error. *)
