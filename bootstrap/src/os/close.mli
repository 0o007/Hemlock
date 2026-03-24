(** Async [close(2)] via io_uring. *)

type t = Ioring.completion

val submit : Fd.t -> (t, int) result
(** [submit fd] submits a [close] for [fd]. Non-blocking. Returns a completion or positive errno. *)

val submit_hlt : Fd.t -> t
(** Like [submit] but raises [Failure] on error. *)

val complete : t -> (unit, int) result
(** [complete t] blocks until the close completes. Returns [Ok ()] or a positive errno. *)

val complete_hlt : t -> unit
(** Like [complete] but raises [Failure] on error. *)
