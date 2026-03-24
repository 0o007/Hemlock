(** Async [openat(2)] via io_uring. *)

module Flag : sig
  (** Modifications to [Flag.t] must be reflected in [uring.c]'s
      [flags_of_hemlock_openat_flag] array. *)
  type t =
    | R_O   (** Open existing file for read, or fail if it does not exist. *)
    | W     (** Create new or truncate existing file and open for write. *)
    | W_A   (** Create new or append to existing file and open for write. *)
    | W_AO  (** Append to existing file and open for write, failing if it does not exist. *)
    | W_C   (** Create new file and open for write, failing if file exists. *)
    | W_O   (** Truncate existing file and open for write, failing if file does not exist. *)
    | RW    (** Create new or truncate existing file and open for read and write. *)
    | RW_A  (** Create new or append to existing file and open for read and write. *)
    | RW_AO (** Append to existing file and open for read and write, failing if not exists. *)
    | RW_C  (** Create new file and open for read and write, failing if file exists. *)
    | RW_O  (** Truncate existing file and open for read and write, failing if not exists. *)

  val to_int : t -> int
  (** [to_int flag] returns the integer index passed to the C dispatch for this flag. *)
end

type t = Ioring.completion

val submit : ?flags:Flag.t -> ?mode:int -> ?dir:Fd.t -> string -> (t, int) result
(** [submit ?flags ?mode ?dir path] submits an [openat] for [path]. [flags] defaults to [R_O],
    [mode] defaults to [0o660], [dir] defaults to [AT_FDCWD]. Non-blocking.
    Returns a completion or a positive errno. *)

val submit_hlt : ?flags:Flag.t -> ?mode:int -> ?dir:Fd.t -> string -> t
(** Like [submit] but raises [Failure] on error. *)

val complete : t -> (Fd.t, int) result
(** [complete t] blocks until the open completes. Returns the new [Fd.t] or a positive errno. *)

val complete_hlt : t -> Fd.t
(** Like [complete] but raises [Failure] on error. *)
