open! Basis.Rudiments
open! Basis
open MapTest
open Map

let test () =
  let test ks = begin
    let map = of_klist ks in
    let sum = reduce ~f:Bitset.union map in
    File.Fmt.stdout
    |> Fmt.fmt "reduce ~f:Bitset.union "
    |> (List.pp Uns.pp) ks
    |> Fmt.fmt " -> "
    |> (Option.fmt Bitset.pp) sum
    |> Fmt.fmt "\n"
    |> ignore
  end in
  let test_lists = [
    [];
    [0];
    [0; 1];
    [0; 1; 2];
    [0; 1; 66];
    [0; 1; 66; 91];
  ] in
  List.iter test_lists ~f:(fun ks ->
    test ks
  )

let _ = test ()
