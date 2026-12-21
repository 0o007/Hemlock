open Basis
open! Basis.Rudiments

type ('a, 'cmp) t = {
  q: (sint, 'a, Sint.cmper_witness) Ordmap.t;
  set: ('a, 'cmp) Set.t;
}

type ('a, 'cmp) cmper = (module Cmper.SMono with type t = 'a and type cmper_witness = 'cmp)

let empty m = {
  q=Ordmap.empty (module Sint);
  set=Set.empty m;
}

let length {set; _} =
  Set.length set

let is_empty {set; _} =
  Set.is_empty set

let push elm {q; set} =
  assert (not (Set.mem elm set));
  let k = match Ordmap.length q with
    | 0 -> Sint.zero
    | _ -> begin
        let kmin, _elm = Ordmap.nth 0 q in
        Sint.pred kmin
      end
  in
  {
    q=Ordmap.insert_hlt ~k ~v:elm q;
    set=Set.insert elm set;
  }

let push_back elm {q; set} =
  assert (not (Set.mem elm set));
  let k = match Ordmap.length q with
    | 0 -> Sint.zero
    | l -> begin
        let kmax, _elm = Ordmap.nth (pred l) q in
        Sint.succ kmax
      end
  in
  {
    q=Ordmap.insert_hlt ~k ~v:elm q;
    set=Set.insert elm set;
  }

let pop {q; set} =
  let k, elm = Ordmap.nth 0 q in
  let q' = Ordmap.remove_hlt k q in
  let set' = Set.remove elm set in
  elm, {q=q'; set=set'}

let mem elm {set; _} =
  Set.mem elm set
