#pragma once

#define CAML_NAME_SPACE
#include <caml/mlvalues.h>

// hemlock_os_submit_inner: Linux.Ioring.op >{os}-> (int64 * int64)
// Dispatches on the OCaml op variant to the appropriate ioring submit function.
// Returns (errno_or_zero, completion_handle) tuple.
CAMLprim value hemlock_os_submit_inner(value a_op);

// hemlock_os_read_complete_inner: Stdlib.Bytes.t -> Linux.Ioring.completion >{os}-> int64
// Waits for a read completion and copies data into the provided OCaml bytes buffer.
// Returns bytes read (>= 0) or negative errno on error.
CAMLprim value hemlock_os_read_complete_inner(value a_bytes, value a_completion);
