#include <stddef.h>
#include <stdint.h>
#include <caml/mlvalues.h>

/* Bit operations on native (Sys.int_size-bit) integers. The tag bit is shifted out, so the
 * operand is treated as an unsigned value with no more than 63 significant bits. */

// val hemlock_intnb_bit_pop: int -> int
CAMLprim value
hemlock_intnb_bit_pop(value a_x) {
    uint64_t x = (uint64_t)Unsigned_long_val(a_x);
    return Val_long(__builtin_popcountl(x));
}

// val hemlock_intnb_bit_clz: int -> int
CAMLprim value
hemlock_intnb_bit_clz(value a_x) {
    uint64_t x = (uint64_t)Unsigned_long_val(a_x);
    // The most significant bit of x is always 0, so discount it.
    return Val_long((x == 0) ? 63 : __builtin_clzl(x) - 1);
}

// val hemlock_intnb_bit_ctz: int -> int
CAMLprim value
hemlock_intnb_bit_ctz(value a_x) {
    uint64_t x = (uint64_t)Unsigned_long_val(a_x);
    return Val_long((x == 0) ? 63 : __builtin_ctzl(x));
}
