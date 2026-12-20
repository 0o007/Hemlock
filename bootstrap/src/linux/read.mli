(** Async [read(2)] via io_uring. *)

type t = private {
  completion: Ioring.completion;
  buffer: Stdlib.Bytes.t;
}
(** Pending read submission. The [buffer] field holds the pre-allocated OCaml buffer into which
    the read data will be copied on [complete]. *)

val default_n : int
(** Default maximum read size in bytes (1024). *)

val submit : ?offset:int -> ?n:int -> ?buf:Stdlib.Bytes.t -> Fd.t -> (t, int) result
(** [submit ?offset ?n ?buf fd] submits a [read] for [fd]. [offset] defaults to [None] (use
    current file position). [n] defaults to [default_n]. If [buf] is provided, its length caps
    [n]. Non-blocking. Returns a [t] or a positive errno. *)

val submit_hlt : ?offset:int -> ?n:int -> ?buf:Stdlib.Bytes.t -> Fd.t -> t
(** Like [submit] but raises [Failure] on error. *)

val complete : t -> (Stdlib.Bytes.t * int, int) result
(** [complete t] blocks until the read completes. Returns [(buffer, n_read)] where [n_read] is
    the number of bytes read and [buffer] is the same buffer provided at submit time (or the
    internally allocated one). Returns a positive errno on error. An [n_read] of 0 indicates
    end-of-file. *)

val complete_hlt : t -> Stdlib.Bytes.t * int
(** Like [complete] but raises [Failure] on error. *)
