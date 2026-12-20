#include <assert.h>
#include <string.h>
#include <threads.h>

#define CAML_NAME_SPACE
#include <caml/memory.h>
#include <caml/mlvalues.h>
#include <caml/alloc.h>

#include "common.h"
#include "ioring.h"
#include "executor.h"

thread_local hemlock_executor_t executor = {0};

hemlock_opt_error_t
hemlock_os_executor_setup(hemlock_executor_t *executor) {
    return hemlock_ioring_setup(&executor->ioring);
}

void
hemlock_os_executor_teardown(hemlock_executor_t *executor) {
    hemlock_ioring_teardown(&executor->ioring);
}

hemlock_executor_t *
hemlock_os_executor_get(void) {
    return &executor;
}

// hemlock_os_executor_user_data_decref: !&Linux.Ioring.completion >{os}-> unit
CAMLprim value
hemlock_os_executor_user_data_decref(value a_user_data) {
    hemlock_user_data_decref((hemlock_user_data_t *)Int64_val(a_user_data));
    return Val_unit;
}

// hemlock_os_executor_user_data_pp: Linux.Fd.t -> &Linux.Ioring.completion >{os}-> unit
CAMLprim value
hemlock_os_executor_user_data_pp(value a_fd, value a_user_data) {
    hemlock_user_data_t *user_data = (hemlock_user_data_t *)Int64_val(a_user_data);
    int fd = Int_val(a_fd);
    hemlock_user_data_pp(fd, 0, user_data);
    return Val_unit;
}

// hemlock_os_executor_complete_inner: !&Linux.Ioring.completion >{os}-> int64
CAMLprim value
hemlock_os_executor_complete_inner(value a_user_data) {
    hemlock_user_data_t *user_data = (hemlock_user_data_t *)Int64_val(a_user_data);
    int64_t res = hemlock_ioring_user_data_complete(user_data, &hemlock_os_executor_get()->ioring);
    return caml_copy_int64(res);
}

// Returns (errno_or_zero: int64 * completion: int64) tuple.
// errno_or_zero is 0 on success, positive errno on error.
// completion is NULL (0) on error.
CAMLprim value
hemlock_os_executor_submit_out(hemlock_opt_error_t oe, hemlock_user_data_t *user_data) {
    CAMLparam0();
    CAMLlocal1(a_ret);
    a_ret = caml_alloc_tuple(2);
    // oe: HEMLOCK_OE_NONE=0, HEMLOCK_OE_ERROR=-1, or positive errno.
    // We return 0 on success, positive errno on failure.
    int64_t errno_val = (oe == HEMLOCK_OE_NONE) ? 0 : (oe > 0 ? (int64_t)oe : (int64_t)EIO);
    Store_field(a_ret, 0, caml_copy_int64(errno_val));
    Store_field(a_ret, 1, caml_copy_int64((uint64_t)user_data));
    CAMLreturn(a_ret);
}

// hemlock_os_executor_nop_submit_inner: unit >{os}-> (int64 * int64)
CAMLprim value
hemlock_os_executor_nop_submit_inner(value a_unit) {
    (void)a_unit;
    hemlock_opt_error_t oe = HEMLOCK_OE_NONE;

    hemlock_user_data_t *user_data = NULL;
    HEMLOCK_OE(oe, hemlock_ioring_nop_submit(&user_data, &hemlock_os_executor_get()->ioring));

LABEL_OUT:
    return hemlock_os_executor_submit_out(oe, user_data);
}

// hemlock_os_executor_setup_inner: unit >{os}-> int
CAMLprim value
hemlock_os_executor_setup_inner(value a_unit) {
    (void)a_unit;
    hemlock_opt_error_t oe = hemlock_os_executor_setup(hemlock_os_executor_get());
    return Val_int(oe == HEMLOCK_OE_NONE ? 0 : 1);
}

// hemlock_os_executor_teardown_inner: unit >{os}-> unit
CAMLprim value
hemlock_os_executor_teardown_inner(value a_unit) {
    (void)a_unit;
    hemlock_os_executor_teardown(hemlock_os_executor_get());
    return Val_unit;
}

// hemlock_os_executor_cqring_pp: Linux.Fd.t >{os}-> unit
CAMLprim value
hemlock_os_executor_cqring_pp(value a_fd) {
    int fd = Int_val(a_fd);
    hemlock_cqring_pp(fd, 0, &hemlock_os_executor_get()->ioring.cqring);
    return Val_unit;
}

// hemlock_os_executor_sqring_pp: Linux.Fd.t >{os}-> unit
CAMLprim value
hemlock_os_executor_sqring_pp(value a_fd) {
    int fd = Int_val(a_fd);
    hemlock_sqring_pp(fd, 0, &hemlock_os_executor_get()->ioring.sqring);
    return Val_unit;
}

// hemlock_os_executor_ioring_pp: Linux.Fd.t >{os}-> unit
CAMLprim value
hemlock_os_executor_ioring_pp(value a_fd) {
    int fd = Int_val(a_fd);
    hemlock_ioring_pp(fd, 0, &hemlock_os_executor_get()->ioring);
    return Val_unit;
}
