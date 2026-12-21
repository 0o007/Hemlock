open! Basis.Rudiments
open! Basis
open! OrdmapTest
open Ordmap

let test () =
  let test ks = begin
    let ordmap = of_klist ks in
    let union = reduce ~f:Bitset.union ordmap in
    File.Fmt.stdout
    |> Fmt.fmt "reduce ~f:Bitset.union "
    |> (List.pp Uns.pp) ks
    |> Fmt.fmt " -> "
    |> (Option.fmt Bitset.pp) union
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
