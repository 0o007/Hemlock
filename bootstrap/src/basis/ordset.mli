(** Ordered set. *)

type ('a, 'cmp) t

include SetIntf.SOrdPoly with type ('a, 'cmp) t := ('a, 'cmp) t

val of_ordmap_keys: ('a, 'v, 'cmp) Ordmap.t -> ('a, 'cmp) t
(** [of_ordmap_keys ordmap] creates a set containing the keys in [ordmap]. Θ(n) time complexity, and
    no key comparisons. *)
