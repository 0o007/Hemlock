type t = int

external stdin_inner : unit -> t = "hemlock_os_fd_stdin_inner"
external stdout_inner : unit -> t = "hemlock_os_fd_stdout_inner"
external stderr_inner : unit -> t = "hemlock_os_fd_stderr_inner"
external at_fdcwd_inner : unit -> t = "hemlock_os_at_fdcwd_inner"

external setup_inner : unit -> int = "hemlock_os_executor_setup_inner"
external teardown_inner : unit -> unit = "hemlock_os_executor_teardown_inner"

let stdin = stdin_inner ()
let stdout = stdout_inner ()
let stderr = stderr_inner ()
let at_fdcwd = at_fdcwd_inner ()

let of_int fd = fd
let to_int fd = fd

let () =
  if setup_inner () <> 0 then
    failwith "Linux.Fd: executor setup failure"

let () = Stdlib.at_exit teardown_inner
