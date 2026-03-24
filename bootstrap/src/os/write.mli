(** Async [write(2)] via io_uring. *)

type t = private {
  completion: Ioring.completion;
  n: int; (** Number of bytes submitted for writing. *)
}
(** Pending write submission. *)

val submit : ?offset:int -> Stdlib.Bytes.t -> Fd.t -> (t, int) result
(** [submit ?offset buf fd] submits a [write] of [buf] to [fd]. [offset] defaults to [None] (use
    current file position). Non-blocking. Returns a [t] or a positive errno. *)

val submit_hlt : ?offset:int -> Stdlib.Bytes.t -> Fd.t -> t
(** Like [submit] but raises [Failure] on error. *)

val complete : t -> (int, int) result
(** [complete t] blocks until the write completes. Returns the number of bytes written (which may
    be less than [t.n] for a partial write) or a positive errno on error. *)

val complete_hlt : t -> int
(** Like [complete] but raises [Failure] on error. *)
