(** Unix file descriptor. *)
type t = int

val stdin : t
val stdout : t
val stderr : t

val of_int : int -> t
val to_int : t -> int

val at_fdcwd : t
(** [at_fdcwd] is the special file descriptor [AT_FDCWD], used to indicate the current working
    directory in [*at] syscalls. *)
