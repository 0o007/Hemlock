(** io_uring submission and completion interface. *)

(** Arguments for a single io_uring submission queue entry. [Fd.t] is always the last field.
    Parameters are in reversed syscall order. *)
type op =
  | Nop
  | Openat of {
      dirfd: Fd.t option; (** Directory fd for relative path resolution; [None] = AT_FDCWD. *)
      path: string;
      flags: int;         (** Linux.Openat.Flag.to_int value. *)
      mode: int;          (** Unix file permission bits. *)
    }
  | Close of {
      fd: Fd.t;
    }
  | Read of {
      fd: Fd.t;
      n: int;             (** Maximum bytes to read. *)
      offset: int option; (** File offset; [None] = use current file position. *)
    }
  | Write of {
      fd: Fd.t;
      buf: Stdlib.Bytes.t;
      offset: int option; (** File offset; [None] = use current file position. *)
    }

(** Opaque handle to a pending io_uring completion (pointer to [hemlock_user_data_t]). *)
type completion

(** [submit op] submits [op] to the io_uring. Non-blocking. Returns a [completion] handle or a
    positive errno on error. *)
val submit : op -> (completion, int) result

(** [complete c] blocks until [c] is complete. Returns the raw result code (e.g. new fd for
    Openat, bytes written for Write) or a positive errno on error. *)
val complete : completion -> (int, int) result

(** [read_complete buf c] blocks until [c] is complete, copies the read data into [buf], and
    returns the number of bytes read or a positive errno on error. *)
val read_complete : Stdlib.Bytes.t -> completion -> (int, int) result
