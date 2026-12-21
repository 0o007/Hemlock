open! Basis.Rudiments
open! Basis
open MapTest
open Map

let test () =
  let test kvs = begin
    let map = of_alist (module UnsTestCmper) kvs in
    File.Fmt.stdout
    |> Fmt.fmt "of_alist "
    |> (List.pp (pp_kv String.pp)) kvs
    |> Fmt.fmt "; to_alist -> "
    |> (List.pp (pp_kv String.pp)) (to_alist map)
    |> Fmt.fmt "\n"
    |> ignore
  end in
  let test_alists = [
    [];
    [(0, "0")];
    [(0, "0"); (1, "1")];
    [(0, "0"); (1, "1"); (2, "2")];
    [(0, "0"); (1, "1"); (66, "66")];
    [(0, "0"); (1, "1"); (66, "66"); (91, "91")];
  ] in
  List.iter test_alists ~f:(fun kvs ->
    test kvs
  )

let _ = test ()
