open! Basis.Rudiments
open! Basis
open Ordset

let test () =
  let test ks = begin
    let ordmap = Ordmap.of_alist (module Uns) (List.map ks ~f:(fun k -> (k, Uns.to_string k))) in
    let ordset = of_ordmap_keys ordmap in
    assert ((length ordset) = (Ordmap.length ordmap));
    assert (equal ordset (of_list (module Uns) ks));
    (* The result must be usable with sets that were created independently. *)
    assert (equal ordset (union ordset (of_list (module Uns) (List.rev ks))));
    List.iter ks ~f:(fun k -> assert (mem k ordset));
    assert (not (mem 42 ordset))
  end in
  List.iter ~f:test [
    [];
    [0];
    [0; 1];
    [2; 1; 0];
    [0; 1; 66; 91];
    [7; 6; 5; 4; 3; 2; 1; 0; 8; 9; 10; 11]
  ]

let _ = test ()
