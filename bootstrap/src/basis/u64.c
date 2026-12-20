#include <stddef.h>
#include <stdint.h>
#include <caml/mlvalues.h>
#include <caml/alloc.h>

// val hemlock_u64_bit_pop: u64 -> uns
CAMLprim value
hemlock_u64_bit_pop(value a_x) {
    uint64_t x = Int64_val(a_x);
    return Val_long(__builtin_popcountl(x));
}

// val hemlock_u64_bit_clz: u64 -> uns
CAMLprim value
hemlock_u64_bit_clz(value a_x) {
    uint64_t x = Int64_val(a_x);
    return Val_long((x == 0) ? 64 : __builtin_clzl(x));
}

// val hemlock_u64_bit_ctz: u64 -> uns
CAMLprim value
hemlock_u64_bit_ctz(value a_x) {
    uint64_t x = Int64_val(a_x);
    return Val_long((x == 0) ? 64 : __builtin_ctzl(x));
}
