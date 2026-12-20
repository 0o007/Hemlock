(** Functors for integers of specific bitwidth. *)

open IntnbIntf

(** Functor for derived functions on an integer of specific bitwidth. *)
module MakeDerived (T : IDerived) : SDerived with type t := T.t

(** Functor for signed integers of specific bitwidth. *)
module MakeI (_ : I) : SI with type t := sint

(** Functor for unsigned integers of specific bitwidth. *)
module MakeU (_ : I) : SU with type t := uns

(** {1 Native integer helpers}

    Helpers for integers stored in OCaml's native [int] representation, where unsigned values use
    all [Sys.int_size] bits. *)

val native_icmp: int -> int -> Cmp.t
(** Signed comparison. *)

val native_ucmp: int -> int -> Cmp.t
(** Unsigned comparison. *)

val native_uzext: int -> int64
(** Zero-extend an unsigned native integer to 64 bits. *)

val native_udiv: int -> int -> int
(** Unsigned division. *)

val native_urem: int -> int -> int
(** Unsigned remainder. *)

val native_uto_real: int -> float
(** Convert an unsigned native integer to the nearest real. *)

external native_bit_pop: int -> int = "hemlock_intnb_bit_pop" [@@noalloc]
(** Population count. *)

external native_bit_clz: int -> int = "hemlock_intnb_bit_clz" [@@noalloc]
(** Count leading zeros in the [Sys.int_size]-bit representation. *)

external native_bit_ctz: int -> int = "hemlock_intnb_bit_ctz" [@@noalloc]
(** Count trailing zeros in the [Sys.int_size]-bit representation. *)
