open Linux

let () =
  (match Mkdirat.mkdirat "testdir" with
    | None -> print_string "mkdir ok\n"
    | Some errno -> Printf.printf "mkdir failed: %d\n" errno);
  (match Mkdirat.mkdirat "testdir" with
    | None -> print_string "mkdir ok\n"
    | Some errno -> Printf.printf "mkdir failed: %d\n" errno)
