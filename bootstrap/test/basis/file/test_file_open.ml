open Basis

external user_data_pp: File.t -> File.Openat.t -> unit = "hemlock_os_executor_user_data_pp"
external sqring_pp: File.t -> unit = "hemlock_os_executor_sqring_pp"

let () =
  let s = File.Openat.submit_hlt ~flag:File.Flag.RW (Path.of_string "file") in
  user_data_pp File.stdout s;
  sqring_pp File.stdout;
  let _ = File.Openat.complete_hlt s in
  user_data_pp File.stdout s;
  sqring_pp File.stdout;
  ()
