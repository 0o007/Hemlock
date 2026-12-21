open Basis
open! Basis.Rudiments

module T = struct
  (* Each value redundantly contains its key, which means that keys need not be considered when
   * comparing the values of equal keys. *)
  type t = (Lr0Item.t, Lr1Item.t, Lr0Item.cmper_witness) Ordmap.t

  let hash_fold t state =
    state |> Ordmap.hash_fold Lr1Item.hash_fold t

  let cmp t0 t1 =
    Ordmap.cmp (fun Lr1Item.{follow=f0; _} Lr1Item.{follow=f1; _} -> Bitset.cmp f0 f1) t0 t1

  let pp t formatter =
    formatter |> Ordmap.pp Lr1Item.pp t

  let fmt_hr precs symbols ?(alt=false) ?(width=0) t formatter =
    List.fmt ~alt ~width (fun (_lr0item, lr1item) formatter ->
      formatter
      |> Lr1Item.pp_hr precs symbols lr1item
    ) (Ordmap.to_alist t) formatter
end
include T
include Identifiable.Make(T)

module Seq = struct
  type container = t
  type elm = Lr1Item.t
  type t = (Lr0Item.t, Lr1Item.t, Lr0Item.cmper_witness) Ordmap.Seq.t

  let length = Ordmap.Seq.length
  let next t =
    match Ordmap.Seq.next t with (_, lr1item), t' -> lr1item, t'

  let next_opt t =
    match Ordmap.Seq.next_opt t with
    | None -> None
    | Some ((_, lr1item), t') -> Some (lr1item, t')

  let init =
    Ordmap.Seq.init
end

let empty =
  Ordmap.empty (module Lr0Item)

let singleton (Lr1Item.{lr0item; _} as lr1item) =
  Ordmap.singleton (module Lr0Item) ~k:lr0item ~v:lr1item

let length =
  Ordmap.length

let is_empty =
  Ordmap.is_empty

let choose t =
  match Ordmap.choose t with
  | None -> None
  | Some (_, lr1item) -> Some lr1item

let get Lr1Item.{lr0item; follow} t =
  match Ordmap.get lr0item t with
  | None -> None
  | Some Lr1Item.{follow=t_follow; _} as lr1item_opt -> begin
      match Bitset.subset t_follow follow with
      | false -> None
      | true -> lr1item_opt
    end

let mem lr1item t =
  Option.is_some (get lr1item t)

let insert (Lr1Item.{lr0item; follow} as lr1item) t =
  Ordmap.amend lr0item ~f:(function
    | None -> Some lr1item
    | Some Lr1Item.{follow=t_follow; _} ->
      Some (Lr1Item.init ~lr0item ~follow:(Bitset.union follow t_follow))
  ) t

let insert_hlt (Lr1Item.{lr0item; follow} as lr1item) t =
  Ordmap.amend lr0item ~f:(function
    | None -> Some lr1item
    | Some Lr1Item.{follow=t_follow; _} -> begin
        let t_follow' = Bitset.union follow t_follow in
        match Cmp.is_eq (Bitset.cmp t_follow t_follow') with
        | true -> halt "Item already present"
        | false -> Some (Lr1Item.init ~lr0item ~follow:t_follow')
      end
  ) t

let merge1 (Lr1Item.{lr0item; follow} as lr1item) t =
  match Ordmap.get lr0item t with
  | None -> true, Ordmap.insert_hlt ~k:lr0item ~v:lr1item t
  | Some Lr1Item.{follow=t_follow; _} -> begin
      match Bitset.subset t_follow follow with
      | true -> false, t
      | false -> begin
          let lr1item' = Lr1Item.init ~lr0item ~follow:(Bitset.union follow t_follow) in
          true, Ordmap.update_hlt ~k:lr0item ~v:lr1item' t
        end
    end

let remove Lr1Item.{lr0item; follow} t =
  Ordmap.amend lr0item ~f:(function
    | None -> None
    | Some Lr1Item.{follow=t_follow; _} -> begin
        let follow' = Bitset.diff t_follow follow in
        match Bitset.is_empty follow' with
        | true -> None
        | false -> Some (Lr1Item.init ~lr0item ~follow:follow')
      end
  ) t

let fold_until ~init ~f t =
  Ordmap.fold_until ~init ~f:(fun accum (_, lr1item) -> f accum lr1item) t

let fold ~init ~f t =
  Ordmap.fold ~init ~f:(fun accum (_, lr1item) -> f accum lr1item) t

let union t0 t1 =
  fold ~init:t1 ~f:(fun t lr1item -> insert lr1item t) t0

let merge t0 t1 =
  fold ~init:(false, t1) ~f:(fun (strict_superset, t) lr1item ->
    let lr1item_strict_superset, t = merge1 lr1item t in
    strict_superset || lr1item_strict_superset, t
  ) t0

let inter t0 t1 =
  Ordmap.inter ~vinter:(fun lr0item Lr1Item.{follow=f0; _} Lr1Item.{follow=f1; _} ->
    let follow = Bitset.inter f0 f1 in
    match Bitset.is_empty follow with
    | true -> None
    | false -> Some (Lr1Item.init ~lr0item ~follow)
  ) t0 t1

let diff t0 t1 =
  Ordmap.diff ~vdiff:(fun lr0item Lr1Item.{follow=f0; _} Lr1Item.{follow=f1; _} ->
    let follow = Bitset.diff f0 f1 in
    match Bitset.is_empty follow with
    | true -> None
    | false -> Some (Lr1Item.init ~lr0item ~follow)
  ) t0 t1

let core t =
  Ordset.of_ordmap_keys t

let core_subset t0 t1 =
  Ordmap.subset ~vsubset:(fun _ _ _ -> true) t0 t1

let is_start t =
  Ordmap.fold_until ~init:false ~f:(fun _ (Lr0Item.{dot; _}, _lr1item) ->
    let is_start = Uns.(dot = 0) in
    is_start, is_start
  ) t

let start_symbol_index t =
  Ordmap.fold_until ~init:None ~f:(fun _ (Lr0Item.{prod={lhs_index; _}; dot}, _lr1item) ->
    let is_start = Uns.(dot = 0) in
    match is_start with
    | false -> None, false
    | true -> Some lhs_index, true
  ) t
  |> Option.value_hlt

let is_accept t =
  fold_until ~init:true ~f:(fun _ lr1item ->
    match Lr1Item.is_accept lr1item with is_accept -> is_accept, not is_accept
  ) t

let compat_lr t0 t1 =
  assert Lr0Itemset.((core t0) = (core t1));
  t0 = t1

let compat_pgm t0 t1 =
  let rec f o_seq t_seq = begin
    let rec compat_weak_follow_inner o_seq t_seq o_follow t_follow = begin
      match Seq.next_opt o_seq, Seq.next_opt t_seq with
      | None, None -> true
      | Some (Lr1Item.{follow=o_follow'; _}, o_seq'), Some (Lr1Item.{follow=t_follow'; _}, t_seq')
        -> begin
            (* Require weakly compatible follow sets for all follow set pairings, as defined by the
             * Pager(1977) algorithm, and as refined by Menhir to prevent phantom conflicts
             * accompanying actual conflicts. *)
            match
              (Bitset.subset (Bitset.union t_follow o_follow') (Bitset.inter o_follow t_follow')),
              (Bitset.subset (Bitset.union o_follow t_follow') (Bitset.inter t_follow o_follow'))
            with
            | true, true -> compat_weak_follow_inner o_seq' t_seq' o_follow t_follow
            | _ -> false
          end
      | None, Some _
      | Some _, None -> not_reached ()
    end in
    match Seq.next_opt o_seq, Seq.next_opt t_seq with
    | None, None -> true
    | Some (Lr1Item.{follow=o_follow; _}, o_seq'), Some (Lr1Item.{follow=t_follow; _}, t_seq') ->
      compat_weak_follow_inner o_seq' t_seq' o_follow t_follow && f o_seq' t_seq'
    | None, Some _
    | Some _, None -> not_reached ()
  end in
  assert Lr0Itemset.((core t0) = (core t1));
  match Uns.(=) (length t0) (length t1) with
  | false -> false
  | true -> begin
      let o_seq = Seq.init t0 in
      let t_seq = Seq.init t1 in
      f o_seq t_seq
    end

let compat_lalr t0 t1 =
  assert Lr0Itemset.((core t0) = (core t1));
  true
