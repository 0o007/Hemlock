open Basis.Rudiments
open Basis

external nop_submit: unit -> (int64 * int64) = "hemlock_os_executor_nop_submit_inner"
external sqring_pp: File.t -> unit = "hemlock_os_executor_sqring_pp"
external user_data_decref: int64 -> unit = "hemlock_os_executor_user_data_decref"

let () =
  let submit_nop () = begin
    let _errno, user_data = nop_submit () in
    user_data_decref user_data
  end in
  sqring_pp File.stdout;
  let () = Range.Uns.iter ~f:(fun _ -> submit_nop ()) (0L=:<32L) in
  sqring_pp File.stdout;
  submit_nop ();
  sqring_pp File.stdout
