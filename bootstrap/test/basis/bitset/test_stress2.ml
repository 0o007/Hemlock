open! Basis.Rudiments
open! Basis
open Bitset

let test () =
  (* test is n^2 time complexity, so keep elms small. *)
  let rec fn elms i e bitset = begin
    let n = Array.length elms in
    match i < n with
    | false -> bitset
    | true -> begin
        let elm = Array.get i elms in
        let bitset' = remove elm (fn elms (succ i) e (insert elm bitset)) in
        assert (equal bitset bitset');
        assert (equal bitset (union bitset bitset'));
        assert (equal bitset (inter bitset bitset'));
        assert (equal e (diff bitset bitset'));
        bitset'
      end
  end in
  (* Random order exercises nonmonotonic insertion order. *)
  let elms = [|114; 2431; 143; 3502; 1570; 2155; 3847; 2547; 3883; 665; 1250; 3817;
    2095; 3937; 1425; 3057; 98; 2442; 2015; 3010; 2010; 2072; 1149; 3884; 1051; 3896;
    171; 3781; 2513; 2699; 241; 1416; 1143; 142; 135; 2776; 212; 2971; 2069; 2531;
    1640; 2669; 1772; 1203; 1039; 3058; 187; 670; 1608; 1470; 3268; 994; 1861; 748;
    1196; 2074; 21; 3349; 1843; 1323; 2413; 3956; 1534; 3997; 1890; 317; 530; 3008;
    3556; 1058; 854; 2195; 4044; 1115; 3326; 1763; 2426; 3168; 4029; 2387; 2689; 2460;
    1776; 1721; 683; 393; 3768; 2033; 2085; 3806; 3531; 37; 7; 607; 2984; 1933; 1599;
    112; 1943; 382|] in
  let e = empty in
  let _ = fn elms 0 e e in
  ()

let _ = test ()
