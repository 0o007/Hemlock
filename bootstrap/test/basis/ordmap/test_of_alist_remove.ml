open! Basis.Rudiments
open! Basis
open! OrdmapTest
open Ordmap

let test () =
  let test k ordmap descr = begin
    validate ordmap;
    File.Fmt.stdout
    |> Fmt.fmt "--- "
    |> Fmt.fmt descr
    |> Fmt.fmt " ---\n"
    |> ignore;
    let ordmap' = remove k ordmap in
    validate ordmap';
    File.Fmt.stdout
    |> Fmt.fmt "remove "
    |> Uns.pp k
    |> Fmt.fmt "\n    "
    |> (fmt_internals ~alt:true ~width:4 String.pp) ordmap
    |> Fmt.fmt " ->\n    "
    |> (fmt_internals ~alt:true ~width:4 String.pp) ordmap'
    |> Fmt.fmt "\n"
    |> ignore
  end in
  let test_tuples = [
    ([(0, "0"); (1, "1")], 2,            "Not member.");
    ([(0, "0")], 0,                       "Member, length 1 -> 0.");
    ([(0, "0"); (1, "1")], 1,            "Member, length 2 -> 1.");
    ([(0, "0"); (1, "1"); (2, "2")], 2, "Member, length 3 -> 2.");
  ] in
  List.iter test_tuples ~f:(fun (kvs, k, descr) ->
    let ordmap = of_alist (module Uns) kvs in
    test k ordmap descr
  )

let _ = test ()
