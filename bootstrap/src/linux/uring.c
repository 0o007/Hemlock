#include <assert.h>
#include <errno.h>
#include <fcntl.h>
#include <stdint.h>
#include <stdlib.h>
#include <string.h>

#define CAML_NAME_SPACE
#include <caml/memory.h>
#include <caml/mlvalues.h>
#include <caml/alloc.h>

#include "common.h"
#include "executor.h"
#include "ioring.h"
#include "uring.h"

// Mapping from Linux.Openat.Flag.t enum index to Unix open(2) flags.
// Order must match the OCaml Flag.t constructor order in openat.ml.
static int flags_of_hemlock_openat_flag[] = {
    /* R_O   */ O_RDONLY,
    /* W     */ O_WRONLY | O_CREAT | O_TRUNC,
    /* W_A   */ O_WRONLY | O_APPEND | O_CREAT,
    /* W_AO  */ O_WRONLY | O_APPEND,
    /* W_C   */ O_WRONLY | O_CREAT | O_EXCL,
    /* W_O   */ O_WRONLY | O_TRUNC,
    /* RW    */ O_RDWR | O_CREAT | O_TRUNC,
    /* RW_A  */ O_RDWR | O_APPEND | O_CREAT,
    /* RW_AO */ O_RDWR | O_APPEND,
    /* RW_C  */ O_RDWR | O_CREAT | O_EXCL,
    /* RW_O  */ O_RDWR | O_TRUNC,
};

/*
 * Dispatch on the OCaml op variant:
 *
 *   type op =
 *     | Nop                                                          (* constant, Val_int(0) *)
 *     | Openat of { dirfd: Fd.t option; path: string;               (* block tag 0 *)
 *                   flags: int; mode: int }
 *     | Close  of { fd: Fd.t }                                       (* block tag 1 *)
 *     | Read   of { fd: Fd.t; n: int; offset: int option }           (* block tag 2 *)
 *     | Write  of { fd: Fd.t; buf: Stdlib.Bytes.t; offset: int option } (* block tag 3 *)
 *
 * Fd.t = int (OCaml unboxed int).
 * int option: None = Val_int(0), Some x = block tag 0 with Field(0) = Val_int(x).
 */
CAMLprim value
hemlock_os_submit_inner(value a_op) {
    CAMLparam1(a_op);

    hemlock_opt_error_t oe = HEMLOCK_OE_NONE;
    hemlock_user_data_t *user_data = NULL;

    if (!Is_block(a_op)) {
        // Nop
        HEMLOCK_OE(oe, hemlock_ioring_nop_submit(&user_data, &hemlock_os_executor_get()->ioring));
    } else {
        switch (Tag_val(a_op)) {
        case 0: { // Openat { dirfd: Fd.t option; path: string; flags: int; mode: int }
            value a_dirfd_opt = Field(a_op, 0);
            int dirfd = Is_long(a_dirfd_opt) ? AT_FDCWD : Int_val(Field(a_dirfd_opt, 0));

            value a_path = Field(a_op, 1);
            size_t path_len = caml_string_length(a_path);
            uint8_t *pathname = (uint8_t *)malloc(path_len + 1);
            assert(pathname != NULL);
            memcpy(pathname, String_val(a_path), path_len);
            pathname[path_len] = '\0';

            int flags_idx = Int_val(Field(a_op, 2));
            int flags = flags_of_hemlock_openat_flag[flags_idx];
            mode_t mode = (mode_t)Int_val(Field(a_op, 3));

            oe = hemlock_ioring_openat_submit(
                &user_data, pathname, flags, mode, dirfd, &hemlock_os_executor_get()->ioring
            );
            if (oe != HEMLOCK_OE_NONE) {
                free(pathname);
            }
            break;
        }
        case 1: { // Close { fd: Fd.t }
            int fd = Int_val(Field(a_op, 0));
            HEMLOCK_OE(
                oe, hemlock_ioring_close_submit(&user_data, fd, &hemlock_os_executor_get()->ioring)
            );
            break;
        }
        case 2: { // Read { fd: Fd.t; n: int; offset: int option }
            int fd = Int_val(Field(a_op, 0));
            uint64_t n = (uint64_t)Int_val(Field(a_op, 1));
            value a_offset_opt = Field(a_op, 2);
            int64_t offset = Is_long(a_offset_opt) ? -1 : (int64_t)Int_val(Field(a_offset_opt, 0));

            uint8_t *buffer = (uint8_t *)malloc(n);
            assert(buffer != NULL);

            oe = hemlock_ioring_read_submit(
                &user_data, fd, buffer, n, offset, &hemlock_os_executor_get()->ioring
            );
            if (oe != HEMLOCK_OE_NONE) {
                free(buffer);
            }
            break;
        }
        case 3: { // Write { fd: Fd.t; buf: Stdlib.Bytes.t; offset: int option }
            int fd = Int_val(Field(a_op, 0));
            uint64_t n = (uint64_t)caml_string_length(Field(a_op, 1));
            uint8_t *src = (uint8_t *)Bytes_val(Field(a_op, 1));
            value a_offset_opt = Field(a_op, 2);
            int64_t offset = Is_long(a_offset_opt) ? -1 : (int64_t)Int_val(Field(a_offset_opt, 0));

            uint8_t *buffer = (uint8_t *)malloc(n);
            assert(buffer != NULL);
            memcpy(buffer, src, n);

            oe = hemlock_ioring_write_submit(
                &user_data, fd, buffer, n, offset, &hemlock_os_executor_get()->ioring
            );
            if (oe != HEMLOCK_OE_NONE) {
                free(buffer);
            }
            break;
        }
        default:
            assert(false);
            break;
        }
    }

LABEL_OUT:
    CAMLreturn(hemlock_os_executor_submit_out(oe, user_data));
}

// hemlock_os_read_complete_inner: Stdlib.Bytes.t -> Linux.Ioring.completion >{os}-> int64
// Blocks until the read completes, then copies data into the OCaml bytes buffer.
// Returns bytes read (>= 0) or negative errno on error.
CAMLprim value
hemlock_os_read_complete_inner(value a_bytes, value a_completion) {
    CAMLparam2(a_bytes, a_completion);

    hemlock_user_data_t *user_data = (hemlock_user_data_t *)Int64_val(a_completion);

    int64_t res = hemlock_ioring_user_data_complete(user_data, &hemlock_os_executor_get()->ioring);

    if (res >= 0) {
        uint8_t *dst = (uint8_t *)Bytes_val(a_bytes);
        memcpy(dst, user_data->buffer, res);
    }

    CAMLreturn(caml_copy_int64(res));
}
