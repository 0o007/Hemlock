open! Basis.Rudiments
open! Basis
open! OrdmapTest
open Ordmap

let test () =
  let rec test ks ordmap = begin
    match ks with
    | [] -> ()
    | k :: ks' -> begin
        assert (not (mem k ordmap));
        assert (Option.is_none (get k ordmap));
        let v = Bitset.singleton k in
        let ordmap' = insert ~k ~v ordmap in
        validate ordmap';
        assert (mem k ordmap');
        assert (Bitset.equal (get_hlt k ordmap') v);
        assert (subset ~vsubset ordmap' ordmap);
        assert (not (subset ~vsubset ordmap ordmap'));
        test ks' ordmap'
      end
  end in
  let ks = [1; 3; 2; 44; 45; 56; 60; 66; 75; 81; 91] in
  test ks (empty (module Uns))

let _ = test ()
