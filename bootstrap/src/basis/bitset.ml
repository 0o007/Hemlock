open Rudiments0

(* Bitsets are arrays of native words, each of which holds `bpw` bits; bit `j` of word `i` is set iff
 * `i * bpw + j` is a member. The representation is canonical (the last word, if any, is non-zero), so
 * structural equality is set equality, and arrays are never mutated once a bitset is constructed. *)
let bpw = 63

module W = struct
  let length (a:int array) =
    Stdlib.Array.length a

  let get i (a:int array) =
    Stdlib.Array.get a i

  let word_index elm =
    Stdlib.(elm / bpw)

  let bit_index elm =
    Stdlib.(elm mod bpw)

  let bit elm =
    Stdlib.(1 lsl (bit_index elm))

  (* Whether `i` (possibly negative, for elements with the most significant bit set) indexes a word of
   * `a`. *)
  let in_range i a =
    Stdlib.(i >= 0 && i < length a)

  (* Bits [b..bpw). *)
  let mask_ge b =
    Stdlib.((-1) lsl b)

  (* Bits [0..b). *)
  let mask_lt b =
    Stdlib.(lnot (mask_ge b))

  (* Bits [0..b]. *)
  let mask_le b =
    Stdlib.((-1) lsr (bpw - 1 - b))

  (* Bits (b..bpw). *)
  let mask_gt b =
    Stdlib.((mask_ge b) lxor (1 lsl b))

  let pop w =
    Intnb.native_bit_pop w

  let ctz w =
    Intnb.native_bit_ctz w

  let floor_lg w =
    Stdlib.(bpw - 1 - (Intnb.native_bit_clz w))

  (* Length of the first `n` words of `a`, with trailing zero words trimmed. *)
  let rec canonical_length n a =
    match n with
    | 0 -> 0
    | _ -> begin
        match get (Stdlib.pred n) a with
        | 0 -> canonical_length (Stdlib.pred n) a
        | _ -> n
      end

  let canonicalize a =
    let n = canonical_length (length a) a in
    match Stdlib.(n = length a) with
    | true -> a
    | false -> Stdlib.Array.sub a 0 n

  (* Index of the first non-zero word in [i..length a), or `length a` if none. *)
  let rec next_nonzero i a =
    match Stdlib.(i < length a) with
    | false -> length a
    | true -> begin
        match get i a with
        | 0 -> next_nonzero (Stdlib.succ i) a
        | _ -> i
      end

  (* Index of the last non-zero word in [0..i], or -1 if none. *)
  let rec prev_nonzero i a =
    match Stdlib.(i < 0) with
    | true -> -1
    | false -> begin
        match get i a with
        | 0 -> prev_nonzero (Stdlib.pred i) a
        | _ -> i
      end

  (* Whether the first `n` words of `a1` are all covered by the corresponding words of `a0`. *)
  let rec covers i n a0 a1 =
    match Stdlib.(i = n) with
    | true -> true
    | false -> begin
        match Stdlib.((get i a1) land (lnot (get i a0))) with
        | 0 -> covers (Stdlib.succ i) n a0 a1
        | _ -> false
      end

  (* Whether the first `n` words of `a0` and `a1` have no bits in common. *)
  let rec disjoint i n a0 a1 =
    match Stdlib.(i = n) with
    | true -> true
    | false -> begin
        match Stdlib.((get i a0) land (get i a1)) with
        | 0 -> disjoint (Stdlib.succ i) n a0 a1
        | _ -> false
      end

  let rec equal i n a0 a1 =
    match Stdlib.(i = n) with
    | true -> true
    | false -> begin
        match Stdlib.((get i a0) = (get i a1)) with
        | true -> equal (Stdlib.succ i) n a0 a1
        | false -> false
      end

  (* Number of set bits in words [0..n). *)
  let rec pop_prefix i n accum a =
    match Stdlib.(i = n) with
    | true -> accum
    | false -> pop_prefix (Stdlib.succ i) n Stdlib.(accum + (pop (get i a))) a

  (* Number of words in the equivalent `Nat.t`, i.e. the number of 64-bit words. *)
  let nat_word_length a =
    match length a with
    | 0 -> 0
    | n -> begin
        let i = Stdlib.pred n in
        Stdlib.((i * bpw + (floor_lg (get i a))) / 64 + 1)
      end

  (* 64-bit word `k` of the equivalent `Nat.t`. *)
  let get64 k a =
    let b = Stdlib.(k * 64) in
    let i = Stdlib.(b / bpw) in
    let off = Stdlib.(b mod bpw) in
    let word i = match Stdlib.(i < length a) with
      | true -> Int64.(logand (of_int (get i a)) max_int)
      | false -> Int64.zero
    in
    Int64.(logor (shift_right_logical (word i) off) (shift_left (word (Stdlib.succ i))
      Stdlib.(bpw - off)))
end

module T = struct
  type t = int array
  type elm = uns

  let length t =
    W.pop_prefix 0 (W.length t) 0 t

  let is_empty t =
    Stdlib.(W.length t = 0)

  let hash_fold t state =
    Hash.State.Gen.init state
    |> Hash.State.Gen.fold_u64 (W.nat_word_length t) ~f:(fun k -> W.get64 k t)
    |> Hash.State.Gen.fini

  let empty = [||]

  let singleton elm =
    let i = W.word_index elm in
    let a = Stdlib.Array.make (Stdlib.succ i) 0 in
    Stdlib.Array.set a i (W.bit elm);
    a

  let mem elm t =
    let i = W.word_index elm in
    W.in_range i t && Stdlib.(((W.get i t) land (W.bit elm)) <> 0)

  let remove elm t =
    match mem elm t with
    | false -> t
    | true -> begin
        let i = W.word_index elm in
        let a = Stdlib.Array.copy t in
        Stdlib.Array.set a i Stdlib.((W.get i a) land (lnot (W.bit elm)));
        W.canonicalize a
      end

  let first_opt t =
    let i = W.next_nonzero 0 t in
    match Stdlib.(i < W.length t) with
    | false -> None
    | true -> Some Stdlib.(i * bpw + (W.ctz (W.get i t)))

  let first t =
    match first_opt t with
    | Some elm -> elm
    | None -> halt "No first element"

  let last_opt t =
    match W.length t with
    | 0 -> None
    | n -> begin
        let i = Stdlib.pred n in
        Some Stdlib.(i * bpw + (W.floor_lg (W.get i t)))
      end

  let next_ge_opt elm t =
    let i = W.word_index elm in
    match W.in_range i t with
    | false -> None
    | true -> begin
        match Stdlib.((W.get i t) land (W.mask_ge (W.bit_index elm))) with
        | 0 -> begin
            let j = W.next_nonzero (Stdlib.succ i) t in
            match Stdlib.(j < W.length t) with
            | false -> None
            | true -> Some Stdlib.(j * bpw + (W.ctz (W.get j t)))
          end
        | w -> Some Stdlib.(i * bpw + (W.ctz w))
      end

  let next_ge elm t =
    match next_ge_opt elm t with
    | Some next_ge -> next_ge
    | None -> halt "No next element"

  let next_gt_opt elm t =
    next_ge_opt (succ elm) t

  let next_gt elm t =
    next_ge (succ elm) t

  let prev_le_opt elm t =
    let i = W.word_index elm in
    match W.in_range i t with
    | false -> begin
        (* Either all members are less than `elm`, or `elm` is too large to be a word index, which
         * means the same thing. *)
        last_opt t
      end
    | true -> begin
        match Stdlib.((W.get i t) land (W.mask_le (W.bit_index elm))) with
        | 0 -> begin
            let j = W.prev_nonzero (Stdlib.pred i) t in
            match Stdlib.(j < 0) with
            | true -> None
            | false -> Some Stdlib.(j * bpw + (W.floor_lg (W.get j t)))
          end
        | w -> Some Stdlib.(i * bpw + (W.floor_lg w))
      end

  let prev_lt_opt elm t =
    match elm with
    | 0 -> None
    | _ -> prev_le_opt (pred elm) t

  let prev_lt elm t =
    match prev_lt_opt elm t with
    | Some prev_lt -> prev_lt
    | None -> halt "No previous element"

  let fold_until ~init ~f t =
    let rec fn_word i w accum f t = begin
      match w with
      | 0 -> fn_words (Stdlib.succ i) accum f t
      | _ -> begin
          let accum', until = f accum Stdlib.(i * bpw + (W.ctz w)) in
          match until with
          | true -> accum'
          | false -> fn_word i Stdlib.(w land (w - 1)) accum' f t
        end
    end
    and fn_words i accum f t = begin
      match Stdlib.(i < W.length t) with
      | false -> accum
      | true -> fn_word i (W.get i t) accum f t
    end in
    fn_words 0 init f t

  let fold_right_until ~init ~f t =
    let rec fn_word i w accum f t = begin
      match w with
      | 0 -> fn_words (Stdlib.pred i) accum f t
      | _ -> begin
          let b = W.floor_lg w in
          let accum', until = f accum Stdlib.(i * bpw + b) in
          match until with
          | true -> accum'
          | false -> fn_word i Stdlib.(w lxor (1 lsl b)) accum' f t
        end
    end
    and fn_words i accum f t = begin
      match Stdlib.(i < 0) with
      | true -> accum
      | false -> fn_word i (W.get i t) accum f t
    end in
    fn_words (Stdlib.pred (W.length t)) init f t

  let nth_nonempty i t =
    assert (not (is_empty t));
    let rec select_bit w k = begin
      match k with
      | 0 -> W.ctz w
      | _ -> select_bit Stdlib.(w land (w - 1)) (Stdlib.pred k)
    end in
    let rec fn j k t = begin
      let w = W.get j t in
      let p = W.pop w in
      match Stdlib.(k < p) with
      | true -> Stdlib.(j * bpw + (select_bit w k))
      | false -> fn (Stdlib.succ j) Stdlib.(k - p) t
    end in
    fn 0 i t

  let nth i t =
    match length t > i with
    | true -> nth_nonempty i t
    | false -> halt "Out of range"

  let nth_opt i t =
    match length t > i with
    | true -> Some (nth_nonempty i t)
    | false -> None

  module Cursor = struct
    module T = struct
      type container = t
      type t = {
        bitset: container;
        i: uns;
        l_opt: uns option;
        r_opt: uns option;
      }

      let cmp {i=i0; _} {i=i1; _} =
        Uns.cmp i0 i1
    end
    include T
    include Cmpable.Make(T)

    let hd bitset =
      {bitset; i=0; l_opt=None; r_opt=first_opt bitset}

    let tl bitset =
      {bitset; i=length bitset; l_opt=last_opt bitset; r_opt=None}

    let succ {bitset; i; l_opt=_; r_opt} =
      match Uns.( <= ) i (length bitset) with
      | false -> halt "Out of bounds"
      | true -> begin
          let r_opt' = match r_opt with
            | Some r -> next_gt_opt r bitset
            | None -> None
          in
          {bitset; i=succ i; l_opt=r_opt; r_opt=r_opt'}
        end

    let pred {bitset; i; l_opt; r_opt=_} =
      match Uns.(i > 0) with
      | false -> halt "Out of bounds"
      | true -> begin
          let l_opt' = match l_opt with
            | Some l -> prev_lt_opt l bitset
            | None -> None
          in
          {bitset; i=pred i; l_opt=l_opt'; r_opt=l_opt}
        end

    let lget {bitset; i=_; l_opt; r_opt} =
      match l_opt, r_opt with
      | Some l, _ -> l
      | _, Some r -> prev_lt r bitset
      | None, None -> halt "No element left of cursor"

    let rget {bitset; i=_; l_opt; r_opt} =
      match l_opt, r_opt with
      | _, Some r -> r
      | Some l, _ -> next_gt l bitset
      | None, None -> halt "No element right of cursor"

    let prev t =
      (* Order operations so as to amortize element search. *)
      let t' = pred t in
      rget t', t'

    let next t =
      (* Order operations so as to amortize element search. *)
      let t' = succ t in
      lget t', t'
  end
end
include T
include Container.MakeMonoFold(T)
include Container.MakeMonoArray(T)

let choose t =
  first_opt t

let choose_hlt t =
  match first_opt t with
  | Some elm -> elm
  | None -> halt "Empty bitset"

(* Number of members less than `elm`. *)
let rank elm t =
  let i = W.word_index elm in
  match W.in_range i t with
  | false -> length t
  | true -> W.pop_prefix 0 i (W.pop Stdlib.((W.get i t) land (W.mask_lt (W.bit_index elm)))) t

(* NB: Result for `[pn]search` is elm's index within bitset, not elm's value. *)
let search elm t =
  match mem elm t with
  | true -> Some (rank elm t)
  | false -> None

let psearch elm t =
  match is_empty t with
  | false -> begin
      match mem elm t with
      | true -> Some (Cmp.Eq, rank elm t)
      | false -> begin
          match prev_lt_opt elm t with
          | None -> Some (Cmp.Lt, 0)
          | Some pelm -> Some (Cmp.Gt, rank pelm t)
        end
    end
  | true -> None

let nsearch elm t =
  match is_empty t with
  | false -> begin
      match mem elm t with
      | true -> Some (Cmp.Eq, rank elm t)
      | false -> begin
          match next_gt_opt elm t with
          | None -> Some (Cmp.Gt, pred (length t))
          | Some _ -> Some (Cmp.Lt, rank elm t)
        end
    end
  | true -> None

(* Seq. *)
module SeqMonoFold2 = struct
  type container = t
  type nonrec elm = elm
  type t = {
    bitset: container;
    i: uns;
    elm_opt: uns option;
  }

  let init container =
    {bitset=container; i=0; elm_opt=None}

  let length {bitset; i; elm_opt=_} =
    length bitset - i

  let next ({bitset; i; elm_opt} as t) =
    assert (length t > 0);
    let elm = match elm_opt with
      | None -> first bitset
      | Some elm -> next_gt elm bitset
    in
    elm, {bitset; i=succ i; elm_opt=Some elm}

  let next_opt ({bitset; i; elm_opt} as t) =
    match length t = 0 with
    | false -> begin
        let elm = match elm_opt with
          | None -> first bitset
          | Some elm -> next_gt elm bitset
        in
        Some (elm, {bitset; i=succ i; elm_opt=Some elm})
      end
    | true -> None

  let cmp = Uns.cmp
end
include Seq.MakeMonoFold2(SeqMonoFold2)
module Seq = SeqMonoFold2

let cmp t0 t1 =
  let n0 = W.length t0 in
  let n1 = W.length t1 in
  let rec fn i t0 t1 = begin
    match Stdlib.(i < 0) with
    | true -> Cmp.Eq
    | false -> begin
        let w0 = W.get i t0 in
        let w1 = W.get i t1 in
        match Stdlib.(w0 = w1) with
        | true -> fn (Stdlib.pred i) t0 t1
        | false -> begin
            (* Compare words as unsigned values. *)
            match Stdlib.((w0 lxor min_int) < (w1 lxor min_int)) with
            | true -> Cmp.Lt
            | false -> Cmp.Gt
          end
      end
  end in
  match Stdlib.(n0 < n1), Stdlib.(n0 = n1) with
  | true, _ -> Cmp.Lt
  | false, true -> fn (Stdlib.pred n0) t0 t1
  | false, false -> Cmp.Gt

let equal t0 t1 =
  let n = W.length t0 in
  Stdlib.(n = W.length t1) && W.equal 0 n t0 t1

let subset t0 t1 =
  let n1 = W.length t1 in
  Stdlib.(n1 <= W.length t0) && W.covers 0 n1 t0 t1

let disjoint t0 t1 =
  W.disjoint 0 Stdlib.(min (W.length t0) (W.length t1)) t0 t1

let insert elm t =
  match mem elm t with
  | true -> t
  | false -> begin
      let i = W.word_index elm in
      let n = W.length t in
      let a = Stdlib.Array.make Stdlib.(max n (succ i)) 0 in
      Stdlib.Array.blit t 0 a 0 n;
      Stdlib.Array.set a i Stdlib.((W.get i a) lor (W.bit elm));
      a
    end

let of_nat nat =
  let nw = Nat.word_length nat in
  let a = Stdlib.Array.make Stdlib.((nw * 64) / bpw + 2) 0 in
  let rec fn k = begin
    match Stdlib.(k < nw) with
    | false -> ()
    | true -> begin
        let w = Nat.get k nat in
        let b = Stdlib.(k * 64) in
        let i = Stdlib.(b / bpw) in
        let off = Stdlib.(b mod bpw) in
        (* Int64.to_int keeps the low 63 bits. *)
        Stdlib.Array.set a i Stdlib.((W.get i a) lor (Int64.to_int (Int64.shift_left w off)));
        Stdlib.Array.set a (Stdlib.succ i)
          Stdlib.((W.get (succ i) a) lor (Int64.to_int (Int64.shift_right_logical w (bpw - off))));
        fn (Stdlib.succ k)
      end
  end in
  fn 0;
  W.canonicalize a

let to_nat t =
  Nat.init (W.nat_word_length t) ~f:(fun k -> W.get64 k t)

(* Bitset containing `elms`, the largest of which is `max_elm`. *)
let of_iter ~iter max_elm =
  let a = Stdlib.Array.make (Stdlib.succ (W.word_index max_elm)) 0 in
  iter (fun elm ->
    let i = W.word_index elm in
    Stdlib.Array.set a i Stdlib.((W.get i a) lor (W.bit elm))
  );
  a

let of_list elms =
  match elms with
  | [] -> empty
  | elm :: elms' -> begin
      let max_elm = List.fold elms' ~init:elm ~f:(fun max_elm elm -> Uns.max max_elm elm) in
      of_iter ~iter:(fun f -> List.iter elms ~f) max_elm
    end

let split elm t =
  let i = W.word_index elm in
  match W.in_range i t with
  | false -> t, None, empty
  | true -> begin
      let b = W.bit_index elm in
      let lt = W.canonicalize (Stdlib.Array.init (Stdlib.succ i) (fun j ->
        match Stdlib.(j = i) with
        | true -> Stdlib.((W.get j t) land (W.mask_lt b))
        | false -> W.get j t
      )) in
      let gt = W.canonicalize (Stdlib.Array.init (W.length t) (fun j ->
        match Stdlib.(j < i), Stdlib.(j = i) with
        | true, _ -> 0
        | false, true -> Stdlib.((W.get j t) land (W.mask_gt b))
        | false, false -> W.get j t
      )) in
      let eq_opt = match mem elm t with
        | true -> Some elm
        | false -> None
      in
      lt, eq_opt, gt
    end

(* Union of `big` and `small`, where `small` has no more words than `big`. *)
let union_big_small big small =
  let n = W.length small in
  match W.covers 0 n big small with
  | true -> big
  | false -> begin
      let a = Stdlib.Array.copy big in
      let rec fn i = begin
        match Stdlib.(i = n) with
        | true -> ()
        | false -> begin
            Stdlib.Array.set a i Stdlib.((W.get i a) lor (W.get i small));
            fn (Stdlib.succ i)
          end
      end in
      fn 0;
      a
    end

let union t0 t1 =
  match Stdlib.(W.length t0 >= W.length t1) with
  | true -> union_big_small t0 t1
  | false -> union_big_small t1 t0

let of_array arr =
  match arr with
  | [||] -> empty
  | _ -> begin
      let max_elm = Array.reduce_hlt arr ~f:(fun max_elm elm -> Uns.max max_elm elm) in
      of_iter ~iter:(fun f -> Array.iter arr ~f) max_elm
    end

let inter t0 t1 =
  let n = Stdlib.(min (W.length t0) (W.length t1)) in
  W.canonicalize (Stdlib.Array.init n (fun i -> Stdlib.((W.get i t0) land (W.get i t1))))

let diff t0 t1 =
  let n1 = W.length t1 in
  match W.disjoint 0 Stdlib.(min (W.length t0) n1) t0 t1 with
  | true -> t0
  | false -> begin
      W.canonicalize (Stdlib.Array.init (W.length t0) (fun i ->
        match Stdlib.(i < n1) with
        | true -> Stdlib.((W.get i t0) land (lnot (W.get i t1)))
        | false -> W.get i t0
      ))
    end

let filter ~f t =
  fold ~init:empty ~f:(fun accum elm ->
    match f elm with
    | false -> accum
    | true -> insert elm accum
  ) t

let filteri ~f t =
  foldi ~init:empty ~f:(fun i accum elm ->
    match f i elm with
    | false -> accum
    | true -> insert elm accum
  ) t

let partition_tf ~f t =
  fold ~init:(empty, empty) ~f:(fun (t_true, t_false) elm ->
    match f elm with
    | true -> (insert elm t_true), t_false
    | false -> t_true, (insert elm t_false)
  ) t

let partitioni_tf ~f t =
  foldi ~init:(empty, empty) ~f:(fun i (t_true, t_false) elm ->
    match f i elm with
    | true -> (insert elm t_true), t_false
    | false -> t_true, (insert elm t_false)
  ) t

let reduce ~f t =
  let rec fn i elm accum t = begin
    match (i < length t) with
    | false -> accum
    | true -> begin
        let elm' = next_gt elm t in
        fn (succ i) elm' (f accum elm') t
      end
  end in
  match is_empty t with
  | true -> None
  | false -> begin
      let elm = first t in
      Some (fn 1 elm elm t)
    end

let reduce_hlt ~f t =
  match reduce ~f t with
  | None -> halt "Empty bitset"
  | Some elm -> elm

let fmt ?(alt=Fmt.alt_default) ?(width=Fmt.width_default) t formatter =
  List.fmt ~alt ~width Uns.pp (to_list t) formatter

let pp t formatter =
  fmt t formatter
