let argv = Array.map Stdlib.Sys.argv ~f:(fun arg ->
  Bytes.of_string_slice (String.C.Slice.of_string arg))

let mkdirat ?dir ?(mode=0o755L) path =
  let mode_int = Int64.to_int mode in
  let path_str = Path.to_string_replace path in
  let dir_fd = match dir with
    | None -> None
    | Some dir -> Some (Int64.to_int (File.fd dir))
  in
  match Hemlock_os.Mkdirat.mkdirat ?dir:dir_fd ~mode:mode_int path_str with
  | None -> None
  | Some errno -> Some (Errno.of_uns_hlt (Int64.of_int errno))
