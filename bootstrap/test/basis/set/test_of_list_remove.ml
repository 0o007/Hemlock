open! Basis.Rudiments
open! Basis
open Set

let test () =
  let test m set descr = begin
    File.Fmt.stdout
    |> Fmt.fmt "--- "
    |> Fmt.fmt descr
    |> Fmt.fmt " ---\n"
    |> Fmt.fmt "remove "
    |> Uns.pp m
    |> Fmt.fmt "\n"
    |> fmt set
    |> Fmt.fmt " -> "
    |> fmt (remove m set)
    |> Fmt.fmt "\n"
    |> ignore
  end in
  let test_tuples = [
    ([0; 1], 2,            "Not member, elm empty.");
    ([1], 91,               "Not member, elm of different value.");
    ([0], 0,                "Member, length 1 -> 0.");
    ([0; 1], 1,            "Member, length 2 -> 1.");
    ([0; 1; 2], 2,        "Member, length 3 -> 2.");
    ([0; 1; 66], 66,      "Member, subnode elms 2 -> 1.");
    ([0; 1; 66; 91], 91, "Member, subnode elms 3 -> 2.");
  ] in
  List.iter test_tuples ~f:(fun (ms, m, descr) ->
    let set = of_list (module Uns) ms in
    test m set descr
  )

let _ = test ()
