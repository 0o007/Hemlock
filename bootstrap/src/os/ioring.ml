type op =
  | Nop
  | Openat of {
      dirfd: Fd.t option;
      path: string;
      flags: int;
      mode: int;
    }
  | Close of {
      fd: Fd.t;
    }
  | Read of {
      fd: Fd.t;
      n: int;
      offset: int option;
    }
  | Write of {
      fd: Fd.t;
      buf: Stdlib.Bytes.t;
      offset: int option;
    }

(* completion is an int64 storing a pointer to hemlock_user_data_t. *)
type completion = int64

external user_data_decref : completion -> unit = "hemlock_os_executor_user_data_decref"

let register_completion_finalizer c =
  if Int64.compare c 0L <> 0 then
    Stdlib.Gc.finalise user_data_decref c

external submit_inner : op -> (int64 * completion) = "hemlock_os_submit_inner"
external complete_inner : completion -> int64 = "hemlock_os_executor_complete_inner"
external read_complete_inner : Stdlib.Bytes.t -> completion -> int64 =
  "hemlock_os_read_complete_inner"

let submit op =
  let errno_val, c = submit_inner op in
  if Int64.compare errno_val 0L <> 0 then
    Error (Int64.to_int errno_val)
  else begin
    register_completion_finalizer c;
    Ok c
  end

let complete c =
  let res = Int64.to_int (complete_inner c) in
  if res < 0 then Error (-res)
  else Ok res

let read_complete buf c =
  let res = Int64.to_int (read_complete_inner buf c) in
  if res < 0 then Error (-res)
  else Ok res
