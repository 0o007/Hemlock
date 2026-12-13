#define CAML_NAME_SPACE
#include <caml/memory.h>
#include <caml/mlvalues.h>
#include <caml/alloc.h>
#include <caml/custom.h>

#include <liburing.h>
#include <liburing/io_uring.h>
#include <sys/socket.h>
#include <sys/syscall.h>
#include <unistd.h>
#include <errno.h>
#include <stdlib.h>
#include <string.h>
#include "sockaddr_stubs.h"


/*****************************************************************************
 * Io_uring_sqe (struct io_uring_sqe)
 *****************************************************************************/

static void hemlock__basis__os__c__liburing__io_uring__sqe__finalize(value v) {
    /* SQE memory is owned by the ring's mmap'd region; do not free. */
    (void)v;
}

static struct custom_operations hemlock__basis__os__c__liburing__io_uring__sqe__ops = {
    "hemlock__basis__os__c__liburing__io_uring__sqe",
    hemlock__basis__os__c__liburing__io_uring__sqe__finalize,
    custom_compare_default,
    custom_hash_default,
    custom_serialize_default,
    custom_deserialize_default,
    custom_compare_ext_default,
    custom_fixed_length_default
};

static value hemlock__basis__os__c__liburing__io_uring__sqe__alloc(struct io_uring_sqe *sqe) {
    value v = caml_alloc_custom(
        &hemlock__basis__os__c__liburing__io_uring__sqe__ops, sizeof(struct io_uring_sqe *), 0, 1);
    *((struct io_uring_sqe **)Data_custom_val(v)) = sqe;
    return v;
}

static struct io_uring_sqe *hemlock__basis__os__c__liburing__io_uring__sqe__of_value(value v) {
    return *((struct io_uring_sqe **)Data_custom_val(v));
}

/*****************************************************************************
 * Io_uring_cqe (struct io_uring_cqe)
 *****************************************************************************/

static void hemlock__basis__os__c__liburing__io_uring__cqe__finalize(value v) {
    /* CQE memory is owned by the ring; do not free. */
    (void)v;
}

static struct custom_operations hemlock__basis__os__c__liburing__io_uring__cqe__ops = {
    "hemlock__basis__os__c__liburing__io_uring__cqe",
    hemlock__basis__os__c__liburing__io_uring__cqe__finalize,
    custom_compare_default,
    custom_hash_default,
    custom_serialize_default,
    custom_deserialize_default,
    custom_compare_ext_default,
    custom_fixed_length_default
};

static value hemlock__basis__os__c__liburing__io_uring__cqe__alloc(struct io_uring_cqe *cqe) {
    value v = caml_alloc_custom(
        &hemlock__basis__os__c__liburing__io_uring__cqe__ops, sizeof(struct io_uring_cqe *), 0, 1);
    *((struct io_uring_cqe **)Data_custom_val(v)) = cqe;
    return v;
}

static struct io_uring_cqe *hemlock__basis__os__c__liburing__io_uring__cqe__of_value(value v) {
    return *((struct io_uring_cqe **)Data_custom_val(v));
}

/*****************************************************************************
 * Io_uring_params (struct io_uring_params)
 *****************************************************************************/

static struct custom_operations hemlock__basis__os__c__liburing__io_uring__params__ops = {
    "hemlock__basis__os__c__liburing__io_uring__params",
    custom_finalize_default,
    custom_compare_default,
    custom_hash_default,
    custom_serialize_default,
    custom_deserialize_default,
    custom_compare_ext_default,
    custom_fixed_length_default
};

static struct io_uring_params *hemlock__basis__os__c__liburing__io_uring__params__of_value(value v) {
    return (struct io_uring_params *)Data_custom_val(v);
}

CAMLprim value
hemlock__basis__os__c__liburing__io_uring__params__make(value unit) {
    CAMLparam1(unit);
    value v = caml_alloc_custom(
        &hemlock__basis__os__c__liburing__io_uring__params__ops,
        sizeof(struct io_uring_params), 0, 1);
    memset(Data_custom_val(v), 0, sizeof(struct io_uring_params));
    CAMLreturn(v);
}

/* Setters */

CAMLprim value
hemlock__basis__os__c__liburing__io_uring__params__set_flags(value a_flags, value a_params) {
    hemlock__basis__os__c__liburing__io_uring__params__of_value(a_params)->flags =
        (__u32)Int64_val(a_flags);
    return Val_unit;
}

CAMLprim value
hemlock__basis__os__c__liburing__io_uring__params__set_sq_thread_cpu(value a_cpu, value a_params) {
    hemlock__basis__os__c__liburing__io_uring__params__of_value(a_params)->sq_thread_cpu =
        (__u32)Int64_val(a_cpu);
    return Val_unit;
}

CAMLprim value
hemlock__basis__os__c__liburing__io_uring__params__set_sq_thread_idle(value a_idle, value a_params) {
    hemlock__basis__os__c__liburing__io_uring__params__of_value(a_params)->sq_thread_idle =
        (__u32)Int64_val(a_idle);
    return Val_unit;
}

CAMLprim value
hemlock__basis__os__c__liburing__io_uring__params__set_wq_fd(value a_fd, value a_params) {
    hemlock__basis__os__c__liburing__io_uring__params__of_value(a_params)->wq_fd =
        (__u32)Int64_val(a_fd);
    return Val_unit;
}

/* Getters — top-level fields */

CAMLprim value hemlock__basis__os__c__liburing__io_uring__params__sq_entries(value a_params) {
    __u32 v = hemlock__basis__os__c__liburing__io_uring__params__of_value(a_params)->sq_entries;
    return caml_copy_int64(v);
}

CAMLprim value hemlock__basis__os__c__liburing__io_uring__params__cq_entries(value a_params) {
    __u32 v = hemlock__basis__os__c__liburing__io_uring__params__of_value(a_params)->cq_entries;
    return caml_copy_int64(v);
}

CAMLprim value hemlock__basis__os__c__liburing__io_uring__params__flags(value a_params) {
    __u32 v = hemlock__basis__os__c__liburing__io_uring__params__of_value(a_params)->flags;
    return caml_copy_int64(v);
}

CAMLprim value hemlock__basis__os__c__liburing__io_uring__params__features(value a_params) {
    __u32 v = hemlock__basis__os__c__liburing__io_uring__params__of_value(a_params)->features;
    return caml_copy_int64(v);
}

/* Getters — sq_off fields */

CAMLprim value hemlock__basis__os__c__liburing__io_uring__params__sq_off_head(value a_params) {
    __u32 v = hemlock__basis__os__c__liburing__io_uring__params__of_value(a_params)->sq_off.head;
    return caml_copy_int64(v);
}

CAMLprim value hemlock__basis__os__c__liburing__io_uring__params__sq_off_tail(value a_params) {
    __u32 v = hemlock__basis__os__c__liburing__io_uring__params__of_value(a_params)->sq_off.tail;
    return caml_copy_int64(v);
}

CAMLprim value hemlock__basis__os__c__liburing__io_uring__params__sq_off_ring_mask(value a_params) {
    __u32 v = hemlock__basis__os__c__liburing__io_uring__params__of_value(a_params)->sq_off.ring_mask;
    return caml_copy_int64(v);
}

CAMLprim value hemlock__basis__os__c__liburing__io_uring__params__sq_off_ring_entries(value a_params) {
    __u32 v = hemlock__basis__os__c__liburing__io_uring__params__of_value(a_params)->sq_off.ring_entries;
    return caml_copy_int64(v);
}

CAMLprim value hemlock__basis__os__c__liburing__io_uring__params__sq_off_flags(value a_params) {
    __u32 v = hemlock__basis__os__c__liburing__io_uring__params__of_value(a_params)->sq_off.flags;
    return caml_copy_int64(v);
}

CAMLprim value hemlock__basis__os__c__liburing__io_uring__params__sq_off_dropped(value a_params) {
    __u32 v = hemlock__basis__os__c__liburing__io_uring__params__of_value(a_params)->sq_off.dropped;
    return caml_copy_int64(v);
}

CAMLprim value hemlock__basis__os__c__liburing__io_uring__params__sq_off_array(value a_params) {
    __u32 v = hemlock__basis__os__c__liburing__io_uring__params__of_value(a_params)->sq_off.array;
    return caml_copy_int64(v);
}

CAMLprim value hemlock__basis__os__c__liburing__io_uring__params__sq_off_user_addr(value a_params) {
    __u64 v = hemlock__basis__os__c__liburing__io_uring__params__of_value(a_params)->sq_off.user_addr;
    return caml_copy_int64(v);
}

/* Getters — cq_off fields */

CAMLprim value hemlock__basis__os__c__liburing__io_uring__params__cq_off_head(value a_params) {
    __u32 v = hemlock__basis__os__c__liburing__io_uring__params__of_value(a_params)->cq_off.head;
    return caml_copy_int64(v);
}

CAMLprim value hemlock__basis__os__c__liburing__io_uring__params__cq_off_tail(value a_params) {
    __u32 v = hemlock__basis__os__c__liburing__io_uring__params__of_value(a_params)->cq_off.tail;
    return caml_copy_int64(v);
}

CAMLprim value hemlock__basis__os__c__liburing__io_uring__params__cq_off_ring_mask(value a_params) {
    __u32 v = hemlock__basis__os__c__liburing__io_uring__params__of_value(a_params)->cq_off.ring_mask;
    return caml_copy_int64(v);
}

CAMLprim value hemlock__basis__os__c__liburing__io_uring__params__cq_off_ring_entries(value a_params) {
    __u32 v = hemlock__basis__os__c__liburing__io_uring__params__of_value(a_params)->cq_off.ring_entries;
    return caml_copy_int64(v);
}

CAMLprim value hemlock__basis__os__c__liburing__io_uring__params__cq_off_overflow(value a_params) {
    __u32 v = hemlock__basis__os__c__liburing__io_uring__params__of_value(a_params)->cq_off.overflow;
    return caml_copy_int64(v);
}

CAMLprim value hemlock__basis__os__c__liburing__io_uring__params__cq_off_cqes(value a_params) {
    __u32 v = hemlock__basis__os__c__liburing__io_uring__params__of_value(a_params)->cq_off.cqes;
    return caml_copy_int64(v);
}

CAMLprim value hemlock__basis__os__c__liburing__io_uring__params__cq_off_flags(value a_params) {
    __u32 v = hemlock__basis__os__c__liburing__io_uring__params__of_value(a_params)->cq_off.flags;
    return caml_copy_int64(v);
}

CAMLprim value hemlock__basis__os__c__liburing__io_uring__params__cq_off_user_addr(value a_params) {
    __u64 v = hemlock__basis__os__c__liburing__io_uring__params__of_value(a_params)->cq_off.user_addr;
    return caml_copy_int64(v);
}

/*****************************************************************************
 * Syscalls
 *****************************************************************************/

/* val io_uring_setup : entries -> params -> (fd, errno) result */
CAMLprim value
hemlock__basis__os__c__liburing__io_uring__setup(value a_entries, value a_params) {
    CAMLparam2(a_entries, a_params);
    CAMLlocal1(v_result);
    struct io_uring_params *p =
        hemlock__basis__os__c__liburing__io_uring__params__of_value(a_params);
    int ret = (int)syscall(SYS_io_uring_setup, (uint32_t)Int64_val(a_entries), p);
    if (ret < 0) {
        v_result = caml_alloc(1, 1);
        Store_field(v_result, 0, Val_int(errno));
    } else {
        v_result = caml_alloc(1, 0);
        Store_field(v_result, 0, caml_copy_int64(ret));
    }
    CAMLreturn(v_result);
}

/* val io_uring_enter : fd -> entries -> entries -> enter_flags -> (entries, errno) result */
CAMLprim value
hemlock__basis__os__c__liburing__io_uring__enter(
    value a_fd, value a_to_submit, value a_min_complete, value a_flags) {
    CAMLparam4(a_fd, a_to_submit, a_min_complete, a_flags);
    CAMLlocal1(v_result);
    int ret = (int)syscall(SYS_io_uring_enter,
        (unsigned int)Int64_val(a_fd),
        (unsigned int)Int64_val(a_to_submit),
        (unsigned int)Int64_val(a_min_complete),
        (unsigned int)Int64_val(a_flags),
        NULL, 0);
    if (ret < 0) {
        v_result = caml_alloc(1, 1);
        Store_field(v_result, 0, Val_int(errno));
    } else {
        v_result = caml_alloc(1, 0);
        Store_field(v_result, 0, caml_copy_int64(ret));
    }
    CAMLreturn(v_result);
}

/* val io_uring_register : fd -> register_op -> buf option -> nr_args -> (res, errno) result */
CAMLprim value
hemlock__basis__os__c__liburing__io_uring__register(
    value a_fd, value a_opcode, value a_buf_opt, value a_nr_args) {
    CAMLparam4(a_fd, a_opcode, a_buf_opt, a_nr_args);
    CAMLlocal1(v_result);
    void *arg = (a_buf_opt == Val_int(0)) ? NULL : (void *)Bytes_val(Field(a_buf_opt, 0));
    int ret = (int)syscall(SYS_io_uring_register,
        (unsigned int)Int64_val(a_fd),
        (unsigned int)Int64_val(a_opcode),
        arg,
        (unsigned int)Int64_val(a_nr_args));
    if (ret < 0) {
        v_result = caml_alloc(1, 1);
        Store_field(v_result, 0, Val_int(errno));
    } else {
        v_result = caml_alloc(1, 0);
        Store_field(v_result, 0, caml_copy_int64(ret));
    }
    CAMLreturn(v_result);
}

/*****************************************************************************
 * Setup flags (IORING_SETUP_*)
 *****************************************************************************/

CAMLprim value hemlock__basis__os__c__liburing__ioring__setup__iopoll(value unit)             { (void)unit; return caml_copy_int64(IORING_SETUP_IOPOLL); }
CAMLprim value hemlock__basis__os__c__liburing__ioring__setup__sqpoll(value unit)             { (void)unit; return caml_copy_int64(IORING_SETUP_SQPOLL); }
CAMLprim value hemlock__basis__os__c__liburing__ioring__setup__sq_aff(value unit)             { (void)unit; return caml_copy_int64(IORING_SETUP_SQ_AFF); }
CAMLprim value hemlock__basis__os__c__liburing__ioring__setup__cqsize(value unit)             { (void)unit; return caml_copy_int64(IORING_SETUP_CQSIZE); }
CAMLprim value hemlock__basis__os__c__liburing__ioring__setup__clamp(value unit)              { (void)unit; return caml_copy_int64(IORING_SETUP_CLAMP); }
CAMLprim value hemlock__basis__os__c__liburing__ioring__setup__attach_wq(value unit)          { (void)unit; return caml_copy_int64(IORING_SETUP_ATTACH_WQ); }
CAMLprim value hemlock__basis__os__c__liburing__ioring__setup__r_disabled(value unit)         { (void)unit; return caml_copy_int64(IORING_SETUP_R_DISABLED); }
CAMLprim value hemlock__basis__os__c__liburing__ioring__setup__submit_all(value unit)         { (void)unit; return caml_copy_int64(IORING_SETUP_SUBMIT_ALL); }
CAMLprim value hemlock__basis__os__c__liburing__ioring__setup__coop_taskrun(value unit)       { (void)unit; return caml_copy_int64(IORING_SETUP_COOP_TASKRUN); }
CAMLprim value hemlock__basis__os__c__liburing__ioring__setup__taskrun_flag(value unit)       { (void)unit; return caml_copy_int64(IORING_SETUP_TASKRUN_FLAG); }
CAMLprim value hemlock__basis__os__c__liburing__ioring__setup__sqe128(value unit)             { (void)unit; return caml_copy_int64(IORING_SETUP_SQE128); }
CAMLprim value hemlock__basis__os__c__liburing__ioring__setup__cqe32(value unit)              { (void)unit; return caml_copy_int64(IORING_SETUP_CQE32); }
CAMLprim value hemlock__basis__os__c__liburing__ioring__setup__single_issuer(value unit)      { (void)unit; return caml_copy_int64(IORING_SETUP_SINGLE_ISSUER); }
CAMLprim value hemlock__basis__os__c__liburing__ioring__setup__defer_taskrun(value unit)      { (void)unit; return caml_copy_int64(IORING_SETUP_DEFER_TASKRUN); }
CAMLprim value hemlock__basis__os__c__liburing__ioring__setup__no_mmap(value unit)            { (void)unit; return caml_copy_int64(IORING_SETUP_NO_MMAP); }
CAMLprim value hemlock__basis__os__c__liburing__ioring__setup__registered_fd_only(value unit) { (void)unit; return caml_copy_int64(IORING_SETUP_REGISTERED_FD_ONLY); }
CAMLprim value hemlock__basis__os__c__liburing__ioring__setup__no_sqarray(value unit)         { (void)unit; return caml_copy_int64(IORING_SETUP_NO_SQARRAY); }
CAMLprim value hemlock__basis__os__c__liburing__ioring__setup__hybrid_iopoll(value unit)      { (void)unit; return caml_copy_int64(IORING_SETUP_HYBRID_IOPOLL); }
CAMLprim value hemlock__basis__os__c__liburing__ioring__setup__cqe_mixed(value unit)          { (void)unit; return caml_copy_int64(IORING_SETUP_CQE_MIXED); }
CAMLprim value hemlock__basis__os__c__liburing__ioring__setup__sqe_mixed(value unit)          { (void)unit; return caml_copy_int64(IORING_SETUP_SQE_MIXED); }
CAMLprim value hemlock__basis__os__c__liburing__ioring__setup__sq_rewind(value unit)          { (void)unit; return caml_copy_int64(IORING_SETUP_SQ_REWIND); }

/*****************************************************************************
 * Feature flags (IORING_FEAT_*)
 *****************************************************************************/

CAMLprim value hemlock__basis__os__c__liburing__ioring__feat__single_mmap(value unit)     { (void)unit; return caml_copy_int64(IORING_FEAT_SINGLE_MMAP); }
CAMLprim value hemlock__basis__os__c__liburing__ioring__feat__nodrop(value unit)           { (void)unit; return caml_copy_int64(IORING_FEAT_NODROP); }
CAMLprim value hemlock__basis__os__c__liburing__ioring__feat__submit_stable(value unit)    { (void)unit; return caml_copy_int64(IORING_FEAT_SUBMIT_STABLE); }
CAMLprim value hemlock__basis__os__c__liburing__ioring__feat__rw_cur_pos(value unit)       { (void)unit; return caml_copy_int64(IORING_FEAT_RW_CUR_POS); }
CAMLprim value hemlock__basis__os__c__liburing__ioring__feat__cur_personality(value unit)  { (void)unit; return caml_copy_int64(IORING_FEAT_CUR_PERSONALITY); }
CAMLprim value hemlock__basis__os__c__liburing__ioring__feat__fast_poll(value unit)        { (void)unit; return caml_copy_int64(IORING_FEAT_FAST_POLL); }
CAMLprim value hemlock__basis__os__c__liburing__ioring__feat__poll_32bits(value unit)      { (void)unit; return caml_copy_int64(IORING_FEAT_POLL_32BITS); }
CAMLprim value hemlock__basis__os__c__liburing__ioring__feat__sqpoll_nonfixed(value unit)  { (void)unit; return caml_copy_int64(IORING_FEAT_SQPOLL_NONFIXED); }
CAMLprim value hemlock__basis__os__c__liburing__ioring__feat__ext_arg(value unit)          { (void)unit; return caml_copy_int64(IORING_FEAT_EXT_ARG); }
CAMLprim value hemlock__basis__os__c__liburing__ioring__feat__native_workers(value unit)   { (void)unit; return caml_copy_int64(IORING_FEAT_NATIVE_WORKERS); }
CAMLprim value hemlock__basis__os__c__liburing__ioring__feat__rsrc_tags(value unit)        { (void)unit; return caml_copy_int64(IORING_FEAT_RSRC_TAGS); }
CAMLprim value hemlock__basis__os__c__liburing__ioring__feat__cqe_skip(value unit)         { (void)unit; return caml_copy_int64(IORING_FEAT_CQE_SKIP); }
CAMLprim value hemlock__basis__os__c__liburing__ioring__feat__linked_file(value unit)      { (void)unit; return caml_copy_int64(IORING_FEAT_LINKED_FILE); }
CAMLprim value hemlock__basis__os__c__liburing__ioring__feat__reg_reg_ring(value unit)     { (void)unit; return caml_copy_int64(IORING_FEAT_REG_REG_RING); }
CAMLprim value hemlock__basis__os__c__liburing__ioring__feat__recvsend_bundle(value unit)  { (void)unit; return caml_copy_int64(IORING_FEAT_RECVSEND_BUNDLE); }
CAMLprim value hemlock__basis__os__c__liburing__ioring__feat__min_timeout(value unit)      { (void)unit; return caml_copy_int64(IORING_FEAT_MIN_TIMEOUT); }
CAMLprim value hemlock__basis__os__c__liburing__ioring__feat__rw_attr(value unit)          { (void)unit; return caml_copy_int64(IORING_FEAT_RW_ATTR); }
CAMLprim value hemlock__basis__os__c__liburing__ioring__feat__no_iowait(value unit)        { (void)unit; return caml_copy_int64(IORING_FEAT_NO_IOWAIT); }

/*****************************************************************************
 * SQE flags (IOSQE_*)
 *****************************************************************************/

CAMLprim value hemlock__basis__os__c__liburing__iosqe__fixed_file(value unit)       { (void)unit; return caml_copy_int64(IOSQE_FIXED_FILE); }
CAMLprim value hemlock__basis__os__c__liburing__iosqe__io_drain(value unit)         { (void)unit; return caml_copy_int64(IOSQE_IO_DRAIN); }
CAMLprim value hemlock__basis__os__c__liburing__iosqe__io_link(value unit)          { (void)unit; return caml_copy_int64(IOSQE_IO_LINK); }
CAMLprim value hemlock__basis__os__c__liburing__iosqe__io_hardlink(value unit)      { (void)unit; return caml_copy_int64(IOSQE_IO_HARDLINK); }
CAMLprim value hemlock__basis__os__c__liburing__iosqe__async(value unit)            { (void)unit; return caml_copy_int64(IOSQE_ASYNC); }
CAMLprim value hemlock__basis__os__c__liburing__iosqe__buffer_select(value unit)    { (void)unit; return caml_copy_int64(IOSQE_BUFFER_SELECT); }
CAMLprim value hemlock__basis__os__c__liburing__iosqe__cqe_skip_success(value unit) { (void)unit; return caml_copy_int64(IOSQE_CQE_SKIP_SUCCESS); }

/*****************************************************************************
 * CQE flags (IORING_CQE_F_*)
 *****************************************************************************/

CAMLprim value hemlock__basis__os__c__liburing__ioring__cqe_f__buffer(value unit)        { (void)unit; return caml_copy_int64(IORING_CQE_F_BUFFER); }
CAMLprim value hemlock__basis__os__c__liburing__ioring__cqe_f__more(value unit)          { (void)unit; return caml_copy_int64(IORING_CQE_F_MORE); }
CAMLprim value hemlock__basis__os__c__liburing__ioring__cqe_f__sock_nonempty(value unit) { (void)unit; return caml_copy_int64(IORING_CQE_F_SOCK_NONEMPTY); }
CAMLprim value hemlock__basis__os__c__liburing__ioring__cqe_f__notif(value unit)         { (void)unit; return caml_copy_int64(IORING_CQE_F_NOTIF); }
CAMLprim value hemlock__basis__os__c__liburing__ioring__cqe_f__buf_more(value unit)      { (void)unit; return caml_copy_int64(IORING_CQE_F_BUF_MORE); }
CAMLprim value hemlock__basis__os__c__liburing__ioring__cqe_f__skip(value unit)          { (void)unit; return caml_copy_int64(IORING_CQE_F_SKIP); }
CAMLprim value hemlock__basis__os__c__liburing__ioring__cqe_f__cqe32(value unit)         { (void)unit; return caml_copy_int64(IORING_CQE_F_32); }
CAMLprim value hemlock__basis__os__c__liburing__ioring__cqe_f__tstamp_hw(value unit)     { (void)unit; return caml_copy_int64(IORING_CQE_F_TSTAMP_HW); }

/*****************************************************************************
 * Enter flags (IORING_ENTER_*)
 *****************************************************************************/

CAMLprim value hemlock__basis__os__c__liburing__ioring__enter__getevents(value unit)        { (void)unit; return caml_copy_int64(IORING_ENTER_GETEVENTS); }
CAMLprim value hemlock__basis__os__c__liburing__ioring__enter__sq_wakeup(value unit)        { (void)unit; return caml_copy_int64(IORING_ENTER_SQ_WAKEUP); }
CAMLprim value hemlock__basis__os__c__liburing__ioring__enter__sq_wait(value unit)          { (void)unit; return caml_copy_int64(IORING_ENTER_SQ_WAIT); }
CAMLprim value hemlock__basis__os__c__liburing__ioring__enter__ext_arg(value unit)          { (void)unit; return caml_copy_int64(IORING_ENTER_EXT_ARG); }
CAMLprim value hemlock__basis__os__c__liburing__ioring__enter__registered_ring(value unit)  { (void)unit; return caml_copy_int64(IORING_ENTER_REGISTERED_RING); }
CAMLprim value hemlock__basis__os__c__liburing__ioring__enter__abs_timer(value unit)        { (void)unit; return caml_copy_int64(IORING_ENTER_ABS_TIMER); }
CAMLprim value hemlock__basis__os__c__liburing__ioring__enter__ext_arg_reg(value unit)      { (void)unit; return caml_copy_int64(IORING_ENTER_EXT_ARG_REG); }
CAMLprim value hemlock__basis__os__c__liburing__ioring__enter__no_iowait(value unit)        { (void)unit; return caml_copy_int64(IORING_ENTER_NO_IOWAIT); }

/*****************************************************************************
 * Register opcodes (IORING_REGISTER_*)
 *****************************************************************************/

_Static_assert(IORING_REGISTER_LAST == 36,
    "New IORING_REGISTER_* opcode(s) added to liburing — expose them in Ioring.Register and update this count");

CAMLprim value hemlock__basis__os__c__liburing__ioring__register__buffers(value unit)           { (void)unit; return caml_copy_int64(IORING_REGISTER_BUFFERS); }
CAMLprim value hemlock__basis__os__c__liburing__ioring__unregister__buffers(value unit)         { (void)unit; return caml_copy_int64(IORING_UNREGISTER_BUFFERS); }
CAMLprim value hemlock__basis__os__c__liburing__ioring__register__files(value unit)             { (void)unit; return caml_copy_int64(IORING_REGISTER_FILES); }
CAMLprim value hemlock__basis__os__c__liburing__ioring__unregister__files(value unit)           { (void)unit; return caml_copy_int64(IORING_UNREGISTER_FILES); }
CAMLprim value hemlock__basis__os__c__liburing__ioring__register__eventfd(value unit)           { (void)unit; return caml_copy_int64(IORING_REGISTER_EVENTFD); }
CAMLprim value hemlock__basis__os__c__liburing__ioring__unregister__eventfd(value unit)         { (void)unit; return caml_copy_int64(IORING_UNREGISTER_EVENTFD); }
CAMLprim value hemlock__basis__os__c__liburing__ioring__register__files_update(value unit)      { (void)unit; return caml_copy_int64(IORING_REGISTER_FILES_UPDATE); }
CAMLprim value hemlock__basis__os__c__liburing__ioring__register__eventfd_async(value unit)     { (void)unit; return caml_copy_int64(IORING_REGISTER_EVENTFD_ASYNC); }
CAMLprim value hemlock__basis__os__c__liburing__ioring__register__probe(value unit)             { (void)unit; return caml_copy_int64(IORING_REGISTER_PROBE); }
CAMLprim value hemlock__basis__os__c__liburing__ioring__register__personality(value unit)       { (void)unit; return caml_copy_int64(IORING_REGISTER_PERSONALITY); }
CAMLprim value hemlock__basis__os__c__liburing__ioring__unregister__personality(value unit)     { (void)unit; return caml_copy_int64(IORING_UNREGISTER_PERSONALITY); }
CAMLprim value hemlock__basis__os__c__liburing__ioring__register__restrictions(value unit)      { (void)unit; return caml_copy_int64(IORING_REGISTER_RESTRICTIONS); }
CAMLprim value hemlock__basis__os__c__liburing__ioring__register__enable_rings(value unit)      { (void)unit; return caml_copy_int64(IORING_REGISTER_ENABLE_RINGS); }
CAMLprim value hemlock__basis__os__c__liburing__ioring__register__files2(value unit)            { (void)unit; return caml_copy_int64(IORING_REGISTER_FILES2); }
CAMLprim value hemlock__basis__os__c__liburing__ioring__register__files_update2(value unit)     { (void)unit; return caml_copy_int64(IORING_REGISTER_FILES_UPDATE2); }
CAMLprim value hemlock__basis__os__c__liburing__ioring__register__buffers2(value unit)          { (void)unit; return caml_copy_int64(IORING_REGISTER_BUFFERS2); }
CAMLprim value hemlock__basis__os__c__liburing__ioring__register__buffers_update(value unit)    { (void)unit; return caml_copy_int64(IORING_REGISTER_BUFFERS_UPDATE); }
CAMLprim value hemlock__basis__os__c__liburing__ioring__register__iowq_aff(value unit)          { (void)unit; return caml_copy_int64(IORING_REGISTER_IOWQ_AFF); }
CAMLprim value hemlock__basis__os__c__liburing__ioring__unregister__iowq_aff(value unit)        { (void)unit; return caml_copy_int64(IORING_UNREGISTER_IOWQ_AFF); }
CAMLprim value hemlock__basis__os__c__liburing__ioring__register__iowq_max_workers(value unit)  { (void)unit; return caml_copy_int64(IORING_REGISTER_IOWQ_MAX_WORKERS); }
CAMLprim value hemlock__basis__os__c__liburing__ioring__register__ring_fds(value unit)          { (void)unit; return caml_copy_int64(IORING_REGISTER_RING_FDS); }
CAMLprim value hemlock__basis__os__c__liburing__ioring__unregister__ring_fds(value unit)        { (void)unit; return caml_copy_int64(IORING_UNREGISTER_RING_FDS); }
CAMLprim value hemlock__basis__os__c__liburing__ioring__register__pbuf_ring(value unit)         { (void)unit; return caml_copy_int64(IORING_REGISTER_PBUF_RING); }
CAMLprim value hemlock__basis__os__c__liburing__ioring__unregister__pbuf_ring(value unit)       { (void)unit; return caml_copy_int64(IORING_UNREGISTER_PBUF_RING); }
CAMLprim value hemlock__basis__os__c__liburing__ioring__register__sync_cancel(value unit)       { (void)unit; return caml_copy_int64(IORING_REGISTER_SYNC_CANCEL); }
CAMLprim value hemlock__basis__os__c__liburing__ioring__register__file_alloc_range(value unit)  { (void)unit; return caml_copy_int64(IORING_REGISTER_FILE_ALLOC_RANGE); }
CAMLprim value hemlock__basis__os__c__liburing__ioring__register__pbuf_status(value unit)       { (void)unit; return caml_copy_int64(IORING_REGISTER_PBUF_STATUS); }
CAMLprim value hemlock__basis__os__c__liburing__ioring__register__napi(value unit)              { (void)unit; return caml_copy_int64(IORING_REGISTER_NAPI); }
CAMLprim value hemlock__basis__os__c__liburing__ioring__unregister__napi(value unit)            { (void)unit; return caml_copy_int64(IORING_UNREGISTER_NAPI); }
CAMLprim value hemlock__basis__os__c__liburing__ioring__register__clock(value unit)             { (void)unit; return caml_copy_int64(IORING_REGISTER_CLOCK); }
CAMLprim value hemlock__basis__os__c__liburing__ioring__register__clone_buffers(value unit)     { (void)unit; return caml_copy_int64(IORING_REGISTER_CLONE_BUFFERS); }
CAMLprim value hemlock__basis__os__c__liburing__ioring__register__send_msg_ring(value unit)     { (void)unit; return caml_copy_int64(IORING_REGISTER_SEND_MSG_RING); }
CAMLprim value hemlock__basis__os__c__liburing__ioring__register__zcrx_ifq(value unit)          { (void)unit; return caml_copy_int64(IORING_REGISTER_ZCRX_IFQ); }
CAMLprim value hemlock__basis__os__c__liburing__ioring__register__resize_rings(value unit)      { (void)unit; return caml_copy_int64(IORING_REGISTER_RESIZE_RINGS); }
CAMLprim value hemlock__basis__os__c__liburing__ioring__register__mem_region(value unit)        { (void)unit; return caml_copy_int64(IORING_REGISTER_MEM_REGION); }
CAMLprim value hemlock__basis__os__c__liburing__ioring__register__query(value unit)             { (void)unit; return caml_copy_int64(IORING_REGISTER_QUERY); }
CAMLprim value hemlock__basis__os__c__liburing__ioring__register__last(value unit)              { (void)unit; return caml_copy_int64(IORING_REGISTER_LAST); }
CAMLprim value hemlock__basis__os__c__liburing__ioring__register__use_registered_ring(value unit) { (void)unit; return caml_copy_int64(IORING_REGISTER_USE_REGISTERED_RING); }

/*****************************************************************************
 * Opcodes (IORING_OP_*)
 *****************************************************************************/

_Static_assert(IORING_OP_LAST == 65,
    "New IORING_OP_* opcode(s) added to liburing — expose them in Ioring.Op and update this count");

CAMLprim value hemlock__basis__os__c__liburing__ioring__op__nop(value unit)              { (void)unit; return caml_copy_int64(IORING_OP_NOP); }
CAMLprim value hemlock__basis__os__c__liburing__ioring__op__readv(value unit)            { (void)unit; return caml_copy_int64(IORING_OP_READV); }
CAMLprim value hemlock__basis__os__c__liburing__ioring__op__writev(value unit)           { (void)unit; return caml_copy_int64(IORING_OP_WRITEV); }
CAMLprim value hemlock__basis__os__c__liburing__ioring__op__fsync(value unit)            { (void)unit; return caml_copy_int64(IORING_OP_FSYNC); }
CAMLprim value hemlock__basis__os__c__liburing__ioring__op__read_fixed(value unit)       { (void)unit; return caml_copy_int64(IORING_OP_READ_FIXED); }
CAMLprim value hemlock__basis__os__c__liburing__ioring__op__write_fixed(value unit)      { (void)unit; return caml_copy_int64(IORING_OP_WRITE_FIXED); }
CAMLprim value hemlock__basis__os__c__liburing__ioring__op__poll_add(value unit)         { (void)unit; return caml_copy_int64(IORING_OP_POLL_ADD); }
CAMLprim value hemlock__basis__os__c__liburing__ioring__op__poll_remove(value unit)      { (void)unit; return caml_copy_int64(IORING_OP_POLL_REMOVE); }
CAMLprim value hemlock__basis__os__c__liburing__ioring__op__sync_file_range(value unit)  { (void)unit; return caml_copy_int64(IORING_OP_SYNC_FILE_RANGE); }
CAMLprim value hemlock__basis__os__c__liburing__ioring__op__sendmsg(value unit)          { (void)unit; return caml_copy_int64(IORING_OP_SENDMSG); }
CAMLprim value hemlock__basis__os__c__liburing__ioring__op__recvmsg(value unit)          { (void)unit; return caml_copy_int64(IORING_OP_RECVMSG); }
CAMLprim value hemlock__basis__os__c__liburing__ioring__op__timeout(value unit)          { (void)unit; return caml_copy_int64(IORING_OP_TIMEOUT); }
CAMLprim value hemlock__basis__os__c__liburing__ioring__op__timeout_remove(value unit)   { (void)unit; return caml_copy_int64(IORING_OP_TIMEOUT_REMOVE); }
CAMLprim value hemlock__basis__os__c__liburing__ioring__op__accept(value unit)           { (void)unit; return caml_copy_int64(IORING_OP_ACCEPT); }
CAMLprim value hemlock__basis__os__c__liburing__ioring__op__async_cancel(value unit)     { (void)unit; return caml_copy_int64(IORING_OP_ASYNC_CANCEL); }
CAMLprim value hemlock__basis__os__c__liburing__ioring__op__link_timeout(value unit)     { (void)unit; return caml_copy_int64(IORING_OP_LINK_TIMEOUT); }
CAMLprim value hemlock__basis__os__c__liburing__ioring__op__connect(value unit)          { (void)unit; return caml_copy_int64(IORING_OP_CONNECT); }
CAMLprim value hemlock__basis__os__c__liburing__ioring__op__fallocate(value unit)        { (void)unit; return caml_copy_int64(IORING_OP_FALLOCATE); }
CAMLprim value hemlock__basis__os__c__liburing__ioring__op__openat(value unit)           { (void)unit; return caml_copy_int64(IORING_OP_OPENAT); }
CAMLprim value hemlock__basis__os__c__liburing__ioring__op__close(value unit)            { (void)unit; return caml_copy_int64(IORING_OP_CLOSE); }
CAMLprim value hemlock__basis__os__c__liburing__ioring__op__files_update(value unit)     { (void)unit; return caml_copy_int64(IORING_OP_FILES_UPDATE); }
CAMLprim value hemlock__basis__os__c__liburing__ioring__op__statx(value unit)            { (void)unit; return caml_copy_int64(IORING_OP_STATX); }
CAMLprim value hemlock__basis__os__c__liburing__ioring__op__read(value unit)             { (void)unit; return caml_copy_int64(IORING_OP_READ); }
CAMLprim value hemlock__basis__os__c__liburing__ioring__op__write(value unit)            { (void)unit; return caml_copy_int64(IORING_OP_WRITE); }
CAMLprim value hemlock__basis__os__c__liburing__ioring__op__fadvise(value unit)          { (void)unit; return caml_copy_int64(IORING_OP_FADVISE); }
CAMLprim value hemlock__basis__os__c__liburing__ioring__op__madvise(value unit)          { (void)unit; return caml_copy_int64(IORING_OP_MADVISE); }
CAMLprim value hemlock__basis__os__c__liburing__ioring__op__send(value unit)             { (void)unit; return caml_copy_int64(IORING_OP_SEND); }
CAMLprim value hemlock__basis__os__c__liburing__ioring__op__recv(value unit)             { (void)unit; return caml_copy_int64(IORING_OP_RECV); }
CAMLprim value hemlock__basis__os__c__liburing__ioring__op__openat2(value unit)          { (void)unit; return caml_copy_int64(IORING_OP_OPENAT2); }
CAMLprim value hemlock__basis__os__c__liburing__ioring__op__epoll_ctl(value unit)        { (void)unit; return caml_copy_int64(IORING_OP_EPOLL_CTL); }
CAMLprim value hemlock__basis__os__c__liburing__ioring__op__splice(value unit)           { (void)unit; return caml_copy_int64(IORING_OP_SPLICE); }
CAMLprim value hemlock__basis__os__c__liburing__ioring__op__provide_buffers(value unit)  { (void)unit; return caml_copy_int64(IORING_OP_PROVIDE_BUFFERS); }
CAMLprim value hemlock__basis__os__c__liburing__ioring__op__remove_buffers(value unit)   { (void)unit; return caml_copy_int64(IORING_OP_REMOVE_BUFFERS); }
CAMLprim value hemlock__basis__os__c__liburing__ioring__op__tee(value unit)              { (void)unit; return caml_copy_int64(IORING_OP_TEE); }
CAMLprim value hemlock__basis__os__c__liburing__ioring__op__shutdown(value unit)         { (void)unit; return caml_copy_int64(IORING_OP_SHUTDOWN); }
CAMLprim value hemlock__basis__os__c__liburing__ioring__op__renameat(value unit)         { (void)unit; return caml_copy_int64(IORING_OP_RENAMEAT); }
CAMLprim value hemlock__basis__os__c__liburing__ioring__op__unlinkat(value unit)         { (void)unit; return caml_copy_int64(IORING_OP_UNLINKAT); }
CAMLprim value hemlock__basis__os__c__liburing__ioring__op__mkdirat(value unit)          { (void)unit; return caml_copy_int64(IORING_OP_MKDIRAT); }
CAMLprim value hemlock__basis__os__c__liburing__ioring__op__symlinkat(value unit)        { (void)unit; return caml_copy_int64(IORING_OP_SYMLINKAT); }
CAMLprim value hemlock__basis__os__c__liburing__ioring__op__linkat(value unit)           { (void)unit; return caml_copy_int64(IORING_OP_LINKAT); }
CAMLprim value hemlock__basis__os__c__liburing__ioring__op__msg_ring(value unit)         { (void)unit; return caml_copy_int64(IORING_OP_MSG_RING); }
CAMLprim value hemlock__basis__os__c__liburing__ioring__op__fsetxattr(value unit)        { (void)unit; return caml_copy_int64(IORING_OP_FSETXATTR); }
CAMLprim value hemlock__basis__os__c__liburing__ioring__op__setxattr(value unit)         { (void)unit; return caml_copy_int64(IORING_OP_SETXATTR); }
CAMLprim value hemlock__basis__os__c__liburing__ioring__op__fgetxattr(value unit)        { (void)unit; return caml_copy_int64(IORING_OP_FGETXATTR); }
CAMLprim value hemlock__basis__os__c__liburing__ioring__op__getxattr(value unit)         { (void)unit; return caml_copy_int64(IORING_OP_GETXATTR); }
CAMLprim value hemlock__basis__os__c__liburing__ioring__op__socket(value unit)           { (void)unit; return caml_copy_int64(IORING_OP_SOCKET); }
CAMLprim value hemlock__basis__os__c__liburing__ioring__op__uring_cmd(value unit)        { (void)unit; return caml_copy_int64(IORING_OP_URING_CMD); }
CAMLprim value hemlock__basis__os__c__liburing__ioring__op__send_zc(value unit)          { (void)unit; return caml_copy_int64(IORING_OP_SEND_ZC); }
CAMLprim value hemlock__basis__os__c__liburing__ioring__op__sendmsg_zc(value unit)       { (void)unit; return caml_copy_int64(IORING_OP_SENDMSG_ZC); }
CAMLprim value hemlock__basis__os__c__liburing__ioring__op__read_multishot(value unit)   { (void)unit; return caml_copy_int64(IORING_OP_READ_MULTISHOT); }
CAMLprim value hemlock__basis__os__c__liburing__ioring__op__waitid(value unit)           { (void)unit; return caml_copy_int64(IORING_OP_WAITID); }
CAMLprim value hemlock__basis__os__c__liburing__ioring__op__futex_wait(value unit)       { (void)unit; return caml_copy_int64(IORING_OP_FUTEX_WAIT); }
CAMLprim value hemlock__basis__os__c__liburing__ioring__op__futex_wake(value unit)       { (void)unit; return caml_copy_int64(IORING_OP_FUTEX_WAKE); }
CAMLprim value hemlock__basis__os__c__liburing__ioring__op__futex_waitv(value unit)      { (void)unit; return caml_copy_int64(IORING_OP_FUTEX_WAITV); }
CAMLprim value hemlock__basis__os__c__liburing__ioring__op__fixed_fd_install(value unit) { (void)unit; return caml_copy_int64(IORING_OP_FIXED_FD_INSTALL); }
CAMLprim value hemlock__basis__os__c__liburing__ioring__op__ftruncate(value unit)        { (void)unit; return caml_copy_int64(IORING_OP_FTRUNCATE); }
CAMLprim value hemlock__basis__os__c__liburing__ioring__op__bind(value unit)             { (void)unit; return caml_copy_int64(IORING_OP_BIND); }
CAMLprim value hemlock__basis__os__c__liburing__ioring__op__listen(value unit)           { (void)unit; return caml_copy_int64(IORING_OP_LISTEN); }
CAMLprim value hemlock__basis__os__c__liburing__ioring__op__recv_zc(value unit)          { (void)unit; return caml_copy_int64(IORING_OP_RECV_ZC); }
CAMLprim value hemlock__basis__os__c__liburing__ioring__op__epoll_wait(value unit)       { (void)unit; return caml_copy_int64(IORING_OP_EPOLL_WAIT); }
CAMLprim value hemlock__basis__os__c__liburing__ioring__op__readv_fixed(value unit)      { (void)unit; return caml_copy_int64(IORING_OP_READV_FIXED); }
CAMLprim value hemlock__basis__os__c__liburing__ioring__op__writev_fixed(value unit)     { (void)unit; return caml_copy_int64(IORING_OP_WRITEV_FIXED); }
CAMLprim value hemlock__basis__os__c__liburing__ioring__op__pipe(value unit)             { (void)unit; return caml_copy_int64(IORING_OP_PIPE); }
CAMLprim value hemlock__basis__os__c__liburing__ioring__op__nop128(value unit)           { (void)unit; return caml_copy_int64(IORING_OP_NOP128); }
CAMLprim value hemlock__basis__os__c__liburing__ioring__op__uring_cmd128(value unit)     { (void)unit; return caml_copy_int64(IORING_OP_URING_CMD128); }
CAMLprim value hemlock__basis__os__c__liburing__ioring__op__last(value unit)             { (void)unit; return caml_copy_int64(IORING_OP_LAST); }

/*****************************************************************************
 * Fsync flags (IORING_FSYNC_*)
 *****************************************************************************/

CAMLprim value hemlock__basis__os__c__liburing__ioring__fsync__datasync(value unit) { (void)unit; return caml_copy_int64(IORING_FSYNC_DATASYNC); }

/*****************************************************************************
 * Timeout flags (IORING_TIMEOUT_*)
 *****************************************************************************/

CAMLprim value hemlock__basis__os__c__liburing__ioring__timeout__abs(value unit)           { (void)unit; return caml_copy_int64(IORING_TIMEOUT_ABS); }
CAMLprim value hemlock__basis__os__c__liburing__ioring__timeout__update(value unit)        { (void)unit; return caml_copy_int64(IORING_TIMEOUT_UPDATE); }
CAMLprim value hemlock__basis__os__c__liburing__ioring__timeout__boottime(value unit)      { (void)unit; return caml_copy_int64(IORING_TIMEOUT_BOOTTIME); }
CAMLprim value hemlock__basis__os__c__liburing__ioring__timeout__realtime(value unit)      { (void)unit; return caml_copy_int64(IORING_TIMEOUT_REALTIME); }
CAMLprim value hemlock__basis__os__c__liburing__ioring__timeout__link_update(value unit)   { (void)unit; return caml_copy_int64(IORING_LINK_TIMEOUT_UPDATE); }
CAMLprim value hemlock__basis__os__c__liburing__ioring__timeout__etime_success(value unit) { (void)unit; return caml_copy_int64(IORING_TIMEOUT_ETIME_SUCCESS); }
CAMLprim value hemlock__basis__os__c__liburing__ioring__timeout__multishot(value unit)     { (void)unit; return caml_copy_int64(IORING_TIMEOUT_MULTISHOT); }
CAMLprim value hemlock__basis__os__c__liburing__ioring__timeout__clock_mask(value unit)    { (void)unit; return caml_copy_int64(IORING_TIMEOUT_CLOCK_MASK); }
CAMLprim value hemlock__basis__os__c__liburing__ioring__timeout__update_mask(value unit)   { (void)unit; return caml_copy_int64(IORING_TIMEOUT_UPDATE_MASK); }

/*****************************************************************************
 * Async cancel flags (IORING_ASYNC_CANCEL_*)
 *****************************************************************************/

CAMLprim value hemlock__basis__os__c__liburing__ioring__async_cancel__all(value unit)      { (void)unit; return caml_copy_int64(IORING_ASYNC_CANCEL_ALL); }
CAMLprim value hemlock__basis__os__c__liburing__ioring__async_cancel__fd(value unit)       { (void)unit; return caml_copy_int64(IORING_ASYNC_CANCEL_FD); }
CAMLprim value hemlock__basis__os__c__liburing__ioring__async_cancel__any(value unit)      { (void)unit; return caml_copy_int64(IORING_ASYNC_CANCEL_ANY); }
CAMLprim value hemlock__basis__os__c__liburing__ioring__async_cancel__fd_fixed(value unit) { (void)unit; return caml_copy_int64(IORING_ASYNC_CANCEL_FD_FIXED); }
CAMLprim value hemlock__basis__os__c__liburing__ioring__async_cancel__userdata(value unit) { (void)unit; return caml_copy_int64(IORING_ASYNC_CANCEL_USERDATA); }
CAMLprim value hemlock__basis__os__c__liburing__ioring__async_cancel__op(value unit)       { (void)unit; return caml_copy_int64(IORING_ASYNC_CANCEL_OP); }

/*****************************************************************************
 * Recv/send flags (IORING_RECVSEND_*)
 *****************************************************************************/

CAMLprim value hemlock__basis__os__c__liburing__ioring__recvsend__poll_first(value unit) { (void)unit; return caml_copy_int64(IORING_RECVSEND_POLL_FIRST); }
CAMLprim value hemlock__basis__os__c__liburing__ioring__recvsend__fixed_buf(value unit)  { (void)unit; return caml_copy_int64(IORING_RECVSEND_FIXED_BUF); }
CAMLprim value hemlock__basis__os__c__liburing__ioring__recvsend__bundle(value unit)     { (void)unit; return caml_copy_int64(IORING_RECVSEND_BUNDLE); }

/*****************************************************************************
 * Poll flags (IORING_POLL_ADD_*)
 *****************************************************************************/

CAMLprim value hemlock__basis__os__c__liburing__ioring__poll__add_multi(value unit)        { (void)unit; return caml_copy_int64(IORING_POLL_ADD_MULTI); }
CAMLprim value hemlock__basis__os__c__liburing__ioring__poll__update_events(value unit)    { (void)unit; return caml_copy_int64(IORING_POLL_UPDATE_EVENTS); }
CAMLprim value hemlock__basis__os__c__liburing__ioring__poll__update_user_data(value unit) { (void)unit; return caml_copy_int64(IORING_POLL_UPDATE_USER_DATA); }
CAMLprim value hemlock__basis__os__c__liburing__ioring__poll__add_level(value unit)        { (void)unit; return caml_copy_int64(IORING_POLL_ADD_LEVEL); }

/*****************************************************************************
 * Msg ring op types (IORING_MSG_*)
 *****************************************************************************/

CAMLprim value hemlock__basis__os__c__liburing__ioring__msg__data(value unit)    { (void)unit; return caml_copy_int64(IORING_MSG_DATA); }
CAMLprim value hemlock__basis__os__c__liburing__ioring__msg__send_fd(value unit) { (void)unit; return caml_copy_int64(IORING_MSG_SEND_FD); }

/*****************************************************************************
 * MSG_RING flags (IORING_MSG_RING_*)
 *****************************************************************************/

CAMLprim value hemlock__basis__os__c__liburing__ioring__msg_ring__cqe_skip(value unit)   { (void)unit; return caml_copy_int64(IORING_MSG_RING_CQE_SKIP); }
CAMLprim value hemlock__basis__os__c__liburing__ioring__msg_ring__flags_pass(value unit) { (void)unit; return caml_copy_int64(IORING_MSG_RING_FLAGS_PASS); }

/*****************************************************************************
 * Send ZC flags (IORING_SEND_ZC_*)
 *****************************************************************************/

CAMLprim value hemlock__basis__os__c__liburing__ioring__send_zc__report_usage(value unit) { (void)unit; return caml_copy_int64(IORING_SEND_ZC_REPORT_USAGE); }

/*****************************************************************************
 * Restriction opcodes (IORING_RESTRICTION_*)
 *****************************************************************************/

_Static_assert(IORING_RESTRICTION_LAST == 4,
    "New IORING_RESTRICTION_* opcode(s) added to liburing — expose them in Ioring.Restriction and update this count");

CAMLprim value hemlock__basis__os__c__liburing__ioring__restriction__register_op(value unit)        { (void)unit; return caml_copy_int64(IORING_RESTRICTION_REGISTER_OP); }
CAMLprim value hemlock__basis__os__c__liburing__ioring__restriction__sqe_op(value unit)             { (void)unit; return caml_copy_int64(IORING_RESTRICTION_SQE_OP); }
CAMLprim value hemlock__basis__os__c__liburing__ioring__restriction__sqe_flags_allowed(value unit)  { (void)unit; return caml_copy_int64(IORING_RESTRICTION_SQE_FLAGS_ALLOWED); }
CAMLprim value hemlock__basis__os__c__liburing__ioring__restriction__sqe_flags_required(value unit) { (void)unit; return caml_copy_int64(IORING_RESTRICTION_SQE_FLAGS_REQUIRED); }
CAMLprim value hemlock__basis__os__c__liburing__ioring__restriction__last(value unit)               { (void)unit; return caml_copy_int64(IORING_RESTRICTION_LAST); }

/*****************************************************************************
 * Io_uring_restriction (struct io_uring_restriction)
 *****************************************************************************/

static struct custom_operations hemlock__basis__os__c__liburing__io_uring__restriction__ops = {
    "hemlock__basis__os__c__liburing__io_uring__restriction",
    custom_finalize_default,
    custom_compare_default,
    custom_hash_default,
    custom_serialize_default,
    custom_deserialize_default,
    custom_compare_ext_default,
    custom_fixed_length_default
};

static struct io_uring_restriction *hemlock__basis__os__c__liburing__io_uring__restriction__of_value(value v) {
    return (struct io_uring_restriction *)Data_custom_val(v);
}

static value hemlock__basis__os__c__liburing__io_uring__restriction__make(__u16 opcode, __u8 op_val) {
    value v = caml_alloc_custom(
        &hemlock__basis__os__c__liburing__io_uring__restriction__ops,
        sizeof(struct io_uring_restriction), 0, 1);
    struct io_uring_restriction *r = (struct io_uring_restriction *)Data_custom_val(v);
    memset(r, 0, sizeof(struct io_uring_restriction));
    r->opcode = opcode;
    r->register_op = op_val; /* all union members share the same storage */
    return v;
}

CAMLprim value
hemlock__basis__os__c__liburing__io_uring__restriction__make_register_op(value a_op) {
    CAMLparam1(a_op);
    CAMLreturn(hemlock__basis__os__c__liburing__io_uring__restriction__make(
        IORING_RESTRICTION_REGISTER_OP, (__u8)Int64_val(a_op)));
}

CAMLprim value
hemlock__basis__os__c__liburing__io_uring__restriction__make_sqe_op(value a_op) {
    CAMLparam1(a_op);
    CAMLreturn(hemlock__basis__os__c__liburing__io_uring__restriction__make(
        IORING_RESTRICTION_SQE_OP, (__u8)Int64_val(a_op)));
}

CAMLprim value
hemlock__basis__os__c__liburing__io_uring__restriction__make_sqe_flags_allowed(value a_flags) {
    CAMLparam1(a_flags);
    CAMLreturn(hemlock__basis__os__c__liburing__io_uring__restriction__make(
        IORING_RESTRICTION_SQE_FLAGS_ALLOWED, (__u8)Int64_val(a_flags)));
}

CAMLprim value
hemlock__basis__os__c__liburing__io_uring__restriction__make_sqe_flags_required(value a_flags) {
    CAMLparam1(a_flags);
    CAMLreturn(hemlock__basis__os__c__liburing__io_uring__restriction__make(
        IORING_RESTRICTION_SQE_FLAGS_REQUIRED, (__u8)Int64_val(a_flags)));
}

/* val to_bytes: t list -> bytes * nr_args */
CAMLprim value
hemlock__basis__os__c__liburing__io_uring__restriction__to_bytes(value a_list) {
    CAMLparam1(a_list);
    CAMLlocal3(v_lst, v_bytes, v_result);

    size_t n = 0;
    v_lst = a_list;
    while (v_lst != Val_int(0)) {
        n++;
        v_lst = Field(v_lst, 1);
    }

    v_bytes = caml_alloc_string(n * sizeof(struct io_uring_restriction));
    struct io_uring_restriction *dst = (struct io_uring_restriction *)Bytes_val(v_bytes);

    v_lst = a_list;
    for (size_t i = 0; i < n; i++) {
        struct io_uring_restriction *src =
            hemlock__basis__os__c__liburing__io_uring__restriction__of_value(Field(v_lst, 0));
        memcpy(&dst[i], src, sizeof(struct io_uring_restriction));
        v_lst = Field(v_lst, 1);
    }

    v_result = caml_alloc(2, 0);
    Store_field(v_result, 0, v_bytes);
    Store_field(v_result, 1, caml_copy_int64(n));
    CAMLreturn(v_result);
}

/*****************************************************************************
 * Io_uring_attr_pi (struct io_uring_attr_pi)
 *****************************************************************************/

static struct custom_operations hemlock__basis__os__c__liburing__io_uring__attr_pi__ops = {
    "hemlock__basis__os__c__liburing__io_uring__attr_pi",
    custom_finalize_default,
    custom_compare_default,
    custom_hash_default,
    custom_serialize_default,
    custom_deserialize_default,
    custom_compare_ext_default,
    custom_fixed_length_default
};

static struct io_uring_attr_pi *hemlock__basis__os__c__liburing__io_uring__attr_pi__of_value(value v) {
    return (struct io_uring_attr_pi *)Data_custom_val(v);
}

CAMLprim value
hemlock__basis__os__c__liburing__io_uring__attr_pi__make(value unit) {
    CAMLparam1(unit);
    value v = caml_alloc_custom(
        &hemlock__basis__os__c__liburing__io_uring__attr_pi__ops,
        sizeof(struct io_uring_attr_pi), 0, 1);
    memset(Data_custom_val(v), 0, sizeof(struct io_uring_attr_pi));
    CAMLreturn(v);
}

CAMLprim value
hemlock__basis__os__c__liburing__io_uring__attr_pi__set_flags(value a_flags, value a_s) {
    hemlock__basis__os__c__liburing__io_uring__attr_pi__of_value(a_s)->flags = (__u16)Int64_val(a_flags);
    return Val_unit;
}

CAMLprim value
hemlock__basis__os__c__liburing__io_uring__attr_pi__set_app_tag(value a_app_tag, value a_s) {
    hemlock__basis__os__c__liburing__io_uring__attr_pi__of_value(a_s)->app_tag = (__u16)Int64_val(a_app_tag);
    return Val_unit;
}

CAMLprim value
hemlock__basis__os__c__liburing__io_uring__attr_pi__set_len(value a_len, value a_s) {
    hemlock__basis__os__c__liburing__io_uring__attr_pi__of_value(a_s)->len = (__u32)Int64_val(a_len);
    return Val_unit;
}

CAMLprim value
hemlock__basis__os__c__liburing__io_uring__attr_pi__set_addr(value a_addr, value a_s) {
    hemlock__basis__os__c__liburing__io_uring__attr_pi__of_value(a_s)->addr = (__u64)Int64_val(a_addr);
    return Val_unit;
}

CAMLprim value
hemlock__basis__os__c__liburing__io_uring__attr_pi__set_seed(value a_seed, value a_s) {
    hemlock__basis__os__c__liburing__io_uring__attr_pi__of_value(a_s)->seed = (__u64)Int64_val(a_seed);
    return Val_unit;
}

/*****************************************************************************
 * Io_uring_files_update (struct io_uring_files_update)
 *****************************************************************************/

static struct custom_operations hemlock__basis__os__c__liburing__io_uring__files_update__ops = {
    "hemlock__basis__os__c__liburing__io_uring__files_update",
    custom_finalize_default,
    custom_compare_default,
    custom_hash_default,
    custom_serialize_default,
    custom_deserialize_default,
    custom_compare_ext_default,
    custom_fixed_length_default
};

static struct io_uring_files_update *hemlock__basis__os__c__liburing__io_uring__files_update__of_value(value v) {
    return (struct io_uring_files_update *)Data_custom_val(v);
}

CAMLprim value
hemlock__basis__os__c__liburing__io_uring__files_update__make(value unit) {
    CAMLparam1(unit);
    value v = caml_alloc_custom(
        &hemlock__basis__os__c__liburing__io_uring__files_update__ops,
        sizeof(struct io_uring_files_update), 0, 1);
    memset(Data_custom_val(v), 0, sizeof(struct io_uring_files_update));
    CAMLreturn(v);
}

CAMLprim value
hemlock__basis__os__c__liburing__io_uring__files_update__set_offset(value a_offset, value a_s) {
    hemlock__basis__os__c__liburing__io_uring__files_update__of_value(a_s)->offset = (__u32)Int64_val(a_offset);
    return Val_unit;
}

CAMLprim value
hemlock__basis__os__c__liburing__io_uring__files_update__set_fds(value a_fds, value a_s) {
    hemlock__basis__os__c__liburing__io_uring__files_update__of_value(a_s)->fds = (__u64)Int64_val(a_fds);
    return Val_unit;
}

/*****************************************************************************
 * Io_uring_rsrc_register (struct io_uring_rsrc_register)
 *****************************************************************************/

static struct custom_operations hemlock__basis__os__c__liburing__io_uring__rsrc_register__ops = {
    "hemlock__basis__os__c__liburing__io_uring__rsrc_register",
    custom_finalize_default,
    custom_compare_default,
    custom_hash_default,
    custom_serialize_default,
    custom_deserialize_default,
    custom_compare_ext_default,
    custom_fixed_length_default
};

static struct io_uring_rsrc_register *hemlock__basis__os__c__liburing__io_uring__rsrc_register__of_value(value v) {
    return (struct io_uring_rsrc_register *)Data_custom_val(v);
}

CAMLprim value
hemlock__basis__os__c__liburing__io_uring__rsrc_register__make(value unit) {
    CAMLparam1(unit);
    value v = caml_alloc_custom(
        &hemlock__basis__os__c__liburing__io_uring__rsrc_register__ops,
        sizeof(struct io_uring_rsrc_register), 0, 1);
    memset(Data_custom_val(v), 0, sizeof(struct io_uring_rsrc_register));
    CAMLreturn(v);
}

CAMLprim value
hemlock__basis__os__c__liburing__io_uring__rsrc_register__set_nr(value a_nr, value a_s) {
    hemlock__basis__os__c__liburing__io_uring__rsrc_register__of_value(a_s)->nr = (__u32)Int64_val(a_nr);
    return Val_unit;
}

CAMLprim value
hemlock__basis__os__c__liburing__io_uring__rsrc_register__set_flags(value a_flags, value a_s) {
    hemlock__basis__os__c__liburing__io_uring__rsrc_register__of_value(a_s)->flags = (__u32)Int64_val(a_flags);
    return Val_unit;
}

CAMLprim value
hemlock__basis__os__c__liburing__io_uring__rsrc_register__set_data(value a_data, value a_s) {
    hemlock__basis__os__c__liburing__io_uring__rsrc_register__of_value(a_s)->data = (__u64)Int64_val(a_data);
    return Val_unit;
}

CAMLprim value
hemlock__basis__os__c__liburing__io_uring__rsrc_register__set_tags(value a_tags, value a_s) {
    hemlock__basis__os__c__liburing__io_uring__rsrc_register__of_value(a_s)->tags = (__u64)Int64_val(a_tags);
    return Val_unit;
}

/*****************************************************************************
 * Io_uring_rsrc_update (struct io_uring_rsrc_update)
 *****************************************************************************/

static struct custom_operations hemlock__basis__os__c__liburing__io_uring__rsrc_update__ops = {
    "hemlock__basis__os__c__liburing__io_uring__rsrc_update",
    custom_finalize_default,
    custom_compare_default,
    custom_hash_default,
    custom_serialize_default,
    custom_deserialize_default,
    custom_compare_ext_default,
    custom_fixed_length_default
};

static struct io_uring_rsrc_update *hemlock__basis__os__c__liburing__io_uring__rsrc_update__of_value(value v) {
    return (struct io_uring_rsrc_update *)Data_custom_val(v);
}

CAMLprim value
hemlock__basis__os__c__liburing__io_uring__rsrc_update__make(value unit) {
    CAMLparam1(unit);
    value v = caml_alloc_custom(
        &hemlock__basis__os__c__liburing__io_uring__rsrc_update__ops,
        sizeof(struct io_uring_rsrc_update), 0, 1);
    memset(Data_custom_val(v), 0, sizeof(struct io_uring_rsrc_update));
    CAMLreturn(v);
}

CAMLprim value
hemlock__basis__os__c__liburing__io_uring__rsrc_update__set_offset(value a_offset, value a_s) {
    hemlock__basis__os__c__liburing__io_uring__rsrc_update__of_value(a_s)->offset = (__u32)Int64_val(a_offset);
    return Val_unit;
}

CAMLprim value
hemlock__basis__os__c__liburing__io_uring__rsrc_update__set_data(value a_data, value a_s) {
    hemlock__basis__os__c__liburing__io_uring__rsrc_update__of_value(a_s)->data = (__u64)Int64_val(a_data);
    return Val_unit;
}

/*****************************************************************************
 * Io_uring_rsrc_update2 (struct io_uring_rsrc_update2)
 *****************************************************************************/

static struct custom_operations hemlock__basis__os__c__liburing__io_uring__rsrc_update2__ops = {
    "hemlock__basis__os__c__liburing__io_uring__rsrc_update2",
    custom_finalize_default,
    custom_compare_default,
    custom_hash_default,
    custom_serialize_default,
    custom_deserialize_default,
    custom_compare_ext_default,
    custom_fixed_length_default
};

static struct io_uring_rsrc_update2 *hemlock__basis__os__c__liburing__io_uring__rsrc_update2__of_value(value v) {
    return (struct io_uring_rsrc_update2 *)Data_custom_val(v);
}

CAMLprim value
hemlock__basis__os__c__liburing__io_uring__rsrc_update2__make(value unit) {
    CAMLparam1(unit);
    value v = caml_alloc_custom(
        &hemlock__basis__os__c__liburing__io_uring__rsrc_update2__ops,
        sizeof(struct io_uring_rsrc_update2), 0, 1);
    memset(Data_custom_val(v), 0, sizeof(struct io_uring_rsrc_update2));
    CAMLreturn(v);
}

CAMLprim value
hemlock__basis__os__c__liburing__io_uring__rsrc_update2__set_offset(value a_offset, value a_s) {
    hemlock__basis__os__c__liburing__io_uring__rsrc_update2__of_value(a_s)->offset = (__u32)Int64_val(a_offset);
    return Val_unit;
}

CAMLprim value
hemlock__basis__os__c__liburing__io_uring__rsrc_update2__set_data(value a_data, value a_s) {
    hemlock__basis__os__c__liburing__io_uring__rsrc_update2__of_value(a_s)->data = (__u64)Int64_val(a_data);
    return Val_unit;
}

CAMLprim value
hemlock__basis__os__c__liburing__io_uring__rsrc_update2__set_tags(value a_tags, value a_s) {
    hemlock__basis__os__c__liburing__io_uring__rsrc_update2__of_value(a_s)->tags = (__u64)Int64_val(a_tags);
    return Val_unit;
}

CAMLprim value
hemlock__basis__os__c__liburing__io_uring__rsrc_update2__set_nr(value a_nr, value a_s) {
    hemlock__basis__os__c__liburing__io_uring__rsrc_update2__of_value(a_s)->nr = (__u32)Int64_val(a_nr);
    return Val_unit;
}

/*****************************************************************************
 * Io_uring_probe (struct io_uring_probe)
 *****************************************************************************/

static void hemlock__basis__os__c__liburing__io_uring__probe__finalize(value v) {
    struct io_uring_probe *p = *((struct io_uring_probe **)Data_custom_val(v));
    if (p != NULL) {
        io_uring_free_probe(p);
        *((struct io_uring_probe **)Data_custom_val(v)) = NULL;
    }
}

static struct custom_operations hemlock__basis__os__c__liburing__io_uring__probe__ops = {
    "hemlock__basis__os__c__liburing__io_uring__probe",
    hemlock__basis__os__c__liburing__io_uring__probe__finalize,
    custom_compare_default,
    custom_hash_default,
    custom_serialize_default,
    custom_deserialize_default,
    custom_compare_ext_default,
    custom_fixed_length_default
};

static struct io_uring_probe *hemlock__basis__os__c__liburing__io_uring__probe__of_value(value v) {
    return *((struct io_uring_probe **)Data_custom_val(v));
}

static value hemlock__basis__os__c__liburing__io_uring__probe__alloc(struct io_uring_probe *p) {
    value v = caml_alloc_custom(
        &hemlock__basis__os__c__liburing__io_uring__probe__ops,
        sizeof(struct io_uring_probe *), 0, 1);
    *((struct io_uring_probe **)Data_custom_val(v)) = p;
    return v;
}

CAMLprim value
hemlock__basis__os__c__liburing__io_uring__probe__get_probe_ring(value a_ring) {
    CAMLparam1(a_ring);
    CAMLlocal2(v_probe, v_result);
    struct io_uring *ring = *((struct io_uring **)Data_custom_val(a_ring));
    struct io_uring_probe *p = io_uring_get_probe_ring(ring);
    if (p == NULL) {
        v_result = caml_alloc(1, 1);
        Store_field(v_result, 0, Val_int(12 /* ENOMEM */));
    } else {
        v_probe = hemlock__basis__os__c__liburing__io_uring__probe__alloc(p);
        v_result = caml_alloc(1, 0);
        Store_field(v_result, 0, v_probe);
    }
    CAMLreturn(v_result);
}

CAMLprim value
hemlock__basis__os__c__liburing__io_uring__probe__get_probe(value unit) {
    CAMLparam1(unit);
    CAMLlocal2(v_probe, v_result);
    struct io_uring_probe *p = io_uring_get_probe();
    if (p == NULL) {
        v_result = caml_alloc(1, 1);
        Store_field(v_result, 0, Val_int(12 /* ENOMEM */));
    } else {
        v_probe = hemlock__basis__os__c__liburing__io_uring__probe__alloc(p);
        v_result = caml_alloc(1, 0);
        Store_field(v_result, 0, v_probe);
    }
    CAMLreturn(v_result);
}

CAMLprim value
hemlock__basis__os__c__liburing__io_uring__probe__last_op(value a_probe) {
    __u8 v = hemlock__basis__os__c__liburing__io_uring__probe__of_value(a_probe)->last_op;
    return caml_copy_int64(v);
}

CAMLprim value
hemlock__basis__os__c__liburing__io_uring__probe__ops_len(value a_probe) {
    __u8 v = hemlock__basis__os__c__liburing__io_uring__probe__of_value(a_probe)->ops_len;
    return caml_copy_int64(v);
}

CAMLprim value
hemlock__basis__os__c__liburing__io_uring__probe__op_supported(value a_op, value a_probe) {
    struct io_uring_probe *p = hemlock__basis__os__c__liburing__io_uring__probe__of_value(a_probe);
    int r = io_uring_opcode_supported(p, (int)Int64_val(a_op));
    return Val_int(r ? 1 : 0);
}

/*****************************************************************************
 * Io_uring_buf_reg (struct io_uring_buf_reg)
 *****************************************************************************/

static struct custom_operations hemlock__basis__os__c__liburing__io_uring__buf_reg__ops = {
    "hemlock__basis__os__c__liburing__io_uring__buf_reg",
    custom_finalize_default,
    custom_compare_default,
    custom_hash_default,
    custom_serialize_default,
    custom_deserialize_default,
    custom_compare_ext_default,
    custom_fixed_length_default
};

static struct io_uring_buf_reg *hemlock__basis__os__c__liburing__io_uring__buf_reg__of_value(value v) {
    return (struct io_uring_buf_reg *)Data_custom_val(v);
}

CAMLprim value
hemlock__basis__os__c__liburing__io_uring__buf_reg__make(value unit) {
    CAMLparam1(unit);
    value v = caml_alloc_custom(
        &hemlock__basis__os__c__liburing__io_uring__buf_reg__ops,
        sizeof(struct io_uring_buf_reg), 0, 1);
    memset(Data_custom_val(v), 0, sizeof(struct io_uring_buf_reg));
    CAMLreturn(v);
}

CAMLprim value
hemlock__basis__os__c__liburing__io_uring__buf_reg__set_ring_addr(value a_ring_addr, value a_s) {
    hemlock__basis__os__c__liburing__io_uring__buf_reg__of_value(a_s)->ring_addr = (__u64)Int64_val(a_ring_addr);
    return Val_unit;
}

CAMLprim value
hemlock__basis__os__c__liburing__io_uring__buf_reg__set_ring_entries(value a_ring_entries, value a_s) {
    hemlock__basis__os__c__liburing__io_uring__buf_reg__of_value(a_s)->ring_entries = (__u32)Int64_val(a_ring_entries);
    return Val_unit;
}

CAMLprim value
hemlock__basis__os__c__liburing__io_uring__buf_reg__set_bgid(value a_bgid, value a_s) {
    hemlock__basis__os__c__liburing__io_uring__buf_reg__of_value(a_s)->bgid = (__u16)Int64_val(a_bgid);
    return Val_unit;
}

CAMLprim value
hemlock__basis__os__c__liburing__io_uring__buf_reg__set_flags(value a_flags, value a_s) {
    hemlock__basis__os__c__liburing__io_uring__buf_reg__of_value(a_s)->flags = (__u16)Int64_val(a_flags);
    return Val_unit;
}

/*****************************************************************************
 * Io_uring_buf_status (struct io_uring_buf_status)
 *****************************************************************************/

static struct custom_operations hemlock__basis__os__c__liburing__io_uring__buf_status__ops = {
    "hemlock__basis__os__c__liburing__io_uring__buf_status",
    custom_finalize_default,
    custom_compare_default,
    custom_hash_default,
    custom_serialize_default,
    custom_deserialize_default,
    custom_compare_ext_default,
    custom_fixed_length_default
};

static struct io_uring_buf_status *hemlock__basis__os__c__liburing__io_uring__buf_status__of_value(value v) {
    return (struct io_uring_buf_status *)Data_custom_val(v);
}

CAMLprim value
hemlock__basis__os__c__liburing__io_uring__buf_status__make(value unit) {
    CAMLparam1(unit);
    value v = caml_alloc_custom(
        &hemlock__basis__os__c__liburing__io_uring__buf_status__ops,
        sizeof(struct io_uring_buf_status), 0, 1);
    memset(Data_custom_val(v), 0, sizeof(struct io_uring_buf_status));
    CAMLreturn(v);
}

CAMLprim value
hemlock__basis__os__c__liburing__io_uring__buf_status__set_buf_group(value a_buf_group, value a_s) {
    hemlock__basis__os__c__liburing__io_uring__buf_status__of_value(a_s)->buf_group = (__u32)Int64_val(a_buf_group);
    return Val_unit;
}

CAMLprim value
hemlock__basis__os__c__liburing__io_uring__buf_status__head(value a_s) {
    __u32 v = hemlock__basis__os__c__liburing__io_uring__buf_status__of_value(a_s)->head;
    return caml_copy_int64(v);
}

/*****************************************************************************
 * Io_uring_buf_ring (struct io_uring_buf_ring)
 *****************************************************************************/

static struct custom_operations hemlock__basis__os__c__liburing__io_uring__buf_ring__ops = {
    "hemlock__basis__os__c__liburing__io_uring__buf_ring",
    custom_finalize_default,
    custom_compare_default,
    custom_hash_default,
    custom_serialize_default,
    custom_deserialize_default,
    custom_compare_ext_default,
    custom_fixed_length_default
};

static struct io_uring_buf_ring *hemlock__basis__os__c__liburing__io_uring__buf_ring__of_value(value v) {
    return *((struct io_uring_buf_ring **)Data_custom_val(v));
}

static value hemlock__basis__os__c__liburing__io_uring__buf_ring__alloc(struct io_uring_buf_ring *br) {
    value v = caml_alloc_custom(
        &hemlock__basis__os__c__liburing__io_uring__buf_ring__ops,
        sizeof(struct io_uring_buf_ring *), 0, 1);
    *((struct io_uring_buf_ring **)Data_custom_val(v)) = br;
    return v;
}

CAMLprim value
hemlock__basis__os__c__liburing__io_uring__buf_ring__setup(
    value a_nentries, value a_bgid, value a_flags, value a_ring) {
    CAMLparam4(a_nentries, a_bgid, a_flags, a_ring);
    CAMLlocal2(v_br, v_result);
    struct io_uring *ring = *((struct io_uring **)Data_custom_val(a_ring));
    int ret = 0;
    struct io_uring_buf_ring *br = io_uring_setup_buf_ring(
        ring,
        (unsigned int)Int64_val(a_nentries),
        (int)Int64_val(a_bgid),
        (unsigned int)Int64_val(a_flags),
        &ret);
    if (br == NULL) {
        v_result = caml_alloc(1, 1);
        Store_field(v_result, 0, Val_int(-ret));
    } else {
        v_br = hemlock__basis__os__c__liburing__io_uring__buf_ring__alloc(br);
        v_result = caml_alloc(1, 0);
        Store_field(v_result, 0, v_br);
    }
    CAMLreturn(v_result);
}

CAMLprim value
hemlock__basis__os__c__liburing__io_uring__buf_ring__free(
    value a_nentries, value a_bgid, value a_br, value a_ring) {
    CAMLparam4(a_nentries, a_bgid, a_br, a_ring);
    CAMLlocal1(v_result);
    struct io_uring *ring = *((struct io_uring **)Data_custom_val(a_ring));
    struct io_uring_buf_ring *br = hemlock__basis__os__c__liburing__io_uring__buf_ring__of_value(a_br);
    int ret = io_uring_free_buf_ring(
        ring, br,
        (unsigned int)Int64_val(a_nentries),
        (int)Int64_val(a_bgid));
    if (ret < 0) {
        v_result = caml_alloc(1, 1);
        Store_field(v_result, 0, Val_int(-ret));
    } else {
        v_result = caml_alloc(1, 0);
        Store_field(v_result, 0, caml_copy_int64(ret));
    }
    CAMLreturn(v_result);
}

CAMLprim value
hemlock__basis__os__c__liburing__io_uring__buf_ring__add_native(
    value a_bid, value a_len, value a_buf, value a_mask, value a_buf_offset, value a_br) {
    CAMLparam5(a_bid, a_len, a_buf, a_mask, a_buf_offset);
    CAMLxparam1(a_br);
    struct io_uring_buf_ring *br = hemlock__basis__os__c__liburing__io_uring__buf_ring__of_value(a_br);
    io_uring_buf_ring_add(
        br,
        (void *)Bytes_val(a_buf),
        (unsigned int)Int64_val(a_len),
        (unsigned short)Int64_val(a_bid),
        (int)Int64_val(a_mask),
        (int)Int64_val(a_buf_offset));
    CAMLreturn(Val_unit);
}

CAMLprim value
hemlock__basis__os__c__liburing__io_uring__buf_ring__add(value *argv, int argn) {
    (void)argn;
    return hemlock__basis__os__c__liburing__io_uring__buf_ring__add_native(
        argv[0], argv[1], argv[2], argv[3], argv[4], argv[5]);
}

CAMLprim value
hemlock__basis__os__c__liburing__io_uring__buf_ring__advance(value a_count, value a_br) {
    struct io_uring_buf_ring *br = hemlock__basis__os__c__liburing__io_uring__buf_ring__of_value(a_br);
    io_uring_buf_ring_advance(br, (int)Int64_val(a_count));
    return Val_unit;
}

/*****************************************************************************
 * Io_uring_napi (struct io_uring_napi)
 *****************************************************************************/

static struct custom_operations hemlock__basis__os__c__liburing__io_uring__napi__ops = {
    "hemlock__basis__os__c__liburing__io_uring__napi",
    custom_finalize_default,
    custom_compare_default,
    custom_hash_default,
    custom_serialize_default,
    custom_deserialize_default,
    custom_compare_ext_default,
    custom_fixed_length_default
};

static struct io_uring_napi *hemlock__basis__os__c__liburing__io_uring__napi__of_value(value v) {
    return (struct io_uring_napi *)Data_custom_val(v);
}

CAMLprim value
hemlock__basis__os__c__liburing__io_uring__napi__make(value unit) {
    CAMLparam1(unit);
    value v = caml_alloc_custom(
        &hemlock__basis__os__c__liburing__io_uring__napi__ops,
        sizeof(struct io_uring_napi), 0, 1);
    memset(Data_custom_val(v), 0, sizeof(struct io_uring_napi));
    CAMLreturn(v);
}

CAMLprim value
hemlock__basis__os__c__liburing__io_uring__napi__set_busy_poll_to(value a_val, value a_s) {
    hemlock__basis__os__c__liburing__io_uring__napi__of_value(a_s)->busy_poll_to = (__u32)Int64_val(a_val);
    return Val_unit;
}

CAMLprim value
hemlock__basis__os__c__liburing__io_uring__napi__set_prefer_busy_poll(value a_val, value a_s) {
    hemlock__basis__os__c__liburing__io_uring__napi__of_value(a_s)->prefer_busy_poll = (__u8)(Int_val(a_val) != 0);
    return Val_unit;
}

CAMLprim value
hemlock__basis__os__c__liburing__io_uring__napi__busy_poll_to(value a_s) {
    __u32 v = hemlock__basis__os__c__liburing__io_uring__napi__of_value(a_s)->busy_poll_to;
    return caml_copy_int64(v);
}

CAMLprim value
hemlock__basis__os__c__liburing__io_uring__napi__prefer_busy_poll(value a_s) {
    __u8 v = hemlock__basis__os__c__liburing__io_uring__napi__of_value(a_s)->prefer_busy_poll;
    return Val_int(v ? 1 : 0);
}

/*****************************************************************************
 * Io_uring_clock_register (struct io_uring_clock_register)
 *****************************************************************************/

static struct custom_operations hemlock__basis__os__c__liburing__io_uring__clock_register__ops = {
    "hemlock__basis__os__c__liburing__io_uring__clock_register",
    custom_finalize_default,
    custom_compare_default,
    custom_hash_default,
    custom_serialize_default,
    custom_deserialize_default,
    custom_compare_ext_default,
    custom_fixed_length_default
};

static struct io_uring_clock_register *hemlock__basis__os__c__liburing__io_uring__clock_register__of_value(value v) {
    return (struct io_uring_clock_register *)Data_custom_val(v);
}

CAMLprim value
hemlock__basis__os__c__liburing__io_uring__clock_register__make(value unit) {
    CAMLparam1(unit);
    value v = caml_alloc_custom(
        &hemlock__basis__os__c__liburing__io_uring__clock_register__ops,
        sizeof(struct io_uring_clock_register), 0, 1);
    memset(Data_custom_val(v), 0, sizeof(struct io_uring_clock_register));
    CAMLreturn(v);
}

CAMLprim value
hemlock__basis__os__c__liburing__io_uring__clock_register__set_clockid(value a_clockid, value a_s) {
    hemlock__basis__os__c__liburing__io_uring__clock_register__of_value(a_s)->clockid = (__u32)Int64_val(a_clockid);
    return Val_unit;
}

/*****************************************************************************
 * Io_uring_clone_buffers (struct io_uring_clone_buffers)
 *****************************************************************************/

static struct custom_operations hemlock__basis__os__c__liburing__io_uring__clone_buffers__ops = {
    "hemlock__basis__os__c__liburing__io_uring__clone_buffers",
    custom_finalize_default,
    custom_compare_default,
    custom_hash_default,
    custom_serialize_default,
    custom_deserialize_default,
    custom_compare_ext_default,
    custom_fixed_length_default
};

static struct io_uring_clone_buffers *hemlock__basis__os__c__liburing__io_uring__clone_buffers__of_value(value v) {
    return (struct io_uring_clone_buffers *)Data_custom_val(v);
}

CAMLprim value
hemlock__basis__os__c__liburing__io_uring__clone_buffers__make(value unit) {
    CAMLparam1(unit);
    value v = caml_alloc_custom(
        &hemlock__basis__os__c__liburing__io_uring__clone_buffers__ops,
        sizeof(struct io_uring_clone_buffers), 0, 1);
    memset(Data_custom_val(v), 0, sizeof(struct io_uring_clone_buffers));
    CAMLreturn(v);
}

CAMLprim value
hemlock__basis__os__c__liburing__io_uring__clone_buffers__set_src_fd(value a_src_fd, value a_s) {
    hemlock__basis__os__c__liburing__io_uring__clone_buffers__of_value(a_s)->src_fd = (__u32)Int64_val(a_src_fd);
    return Val_unit;
}

CAMLprim value
hemlock__basis__os__c__liburing__io_uring__clone_buffers__set_flags(value a_flags, value a_s) {
    hemlock__basis__os__c__liburing__io_uring__clone_buffers__of_value(a_s)->flags = (__u32)Int64_val(a_flags);
    return Val_unit;
}

CAMLprim value
hemlock__basis__os__c__liburing__io_uring__clone_buffers__set_src_off(value a_src_off, value a_s) {
    hemlock__basis__os__c__liburing__io_uring__clone_buffers__of_value(a_s)->src_off = (__u32)Int64_val(a_src_off);
    return Val_unit;
}

CAMLprim value
hemlock__basis__os__c__liburing__io_uring__clone_buffers__set_dst_off(value a_dst_off, value a_s) {
    hemlock__basis__os__c__liburing__io_uring__clone_buffers__of_value(a_s)->dst_off = (__u32)Int64_val(a_dst_off);
    return Val_unit;
}

CAMLprim value
hemlock__basis__os__c__liburing__io_uring__clone_buffers__set_nr(value a_nr, value a_s) {
    hemlock__basis__os__c__liburing__io_uring__clone_buffers__of_value(a_s)->nr = (__u32)Int64_val(a_nr);
    return Val_unit;
}

/*****************************************************************************
 * Io_uring_sync_cancel_reg (struct io_uring_sync_cancel_reg)
 *****************************************************************************/

static struct custom_operations hemlock__basis__os__c__liburing__io_uring__sync_cancel_reg__ops = {
    "hemlock__basis__os__c__liburing__io_uring__sync_cancel_reg",
    custom_finalize_default,
    custom_compare_default,
    custom_hash_default,
    custom_serialize_default,
    custom_deserialize_default,
    custom_compare_ext_default,
    custom_fixed_length_default
};

static struct io_uring_sync_cancel_reg *hemlock__basis__os__c__liburing__io_uring__sync_cancel_reg__of_value(value v) {
    return (struct io_uring_sync_cancel_reg *)Data_custom_val(v);
}

CAMLprim value
hemlock__basis__os__c__liburing__io_uring__sync_cancel_reg__make(value unit) {
    CAMLparam1(unit);
    value v = caml_alloc_custom(
        &hemlock__basis__os__c__liburing__io_uring__sync_cancel_reg__ops,
        sizeof(struct io_uring_sync_cancel_reg), 0, 1);
    memset(Data_custom_val(v), 0, sizeof(struct io_uring_sync_cancel_reg));
    CAMLreturn(v);
}

CAMLprim value
hemlock__basis__os__c__liburing__io_uring__sync_cancel_reg__set_addr(value a_addr, value a_s) {
    hemlock__basis__os__c__liburing__io_uring__sync_cancel_reg__of_value(a_s)->addr = (__u64)Int64_val(a_addr);
    return Val_unit;
}

CAMLprim value
hemlock__basis__os__c__liburing__io_uring__sync_cancel_reg__set_fd(value a_fd, value a_s) {
    hemlock__basis__os__c__liburing__io_uring__sync_cancel_reg__of_value(a_s)->fd = (__s32)Int64_val(a_fd);
    return Val_unit;
}

CAMLprim value
hemlock__basis__os__c__liburing__io_uring__sync_cancel_reg__set_flags(value a_flags, value a_s) {
    hemlock__basis__os__c__liburing__io_uring__sync_cancel_reg__of_value(a_s)->flags = (__u32)Int64_val(a_flags);
    return Val_unit;
}

CAMLprim value
hemlock__basis__os__c__liburing__io_uring__sync_cancel_reg__set_timeout_tv_sec(value a_tv_sec, value a_s) {
    hemlock__basis__os__c__liburing__io_uring__sync_cancel_reg__of_value(a_s)->timeout.tv_sec = (__s64)Int64_val(a_tv_sec);
    return Val_unit;
}

CAMLprim value
hemlock__basis__os__c__liburing__io_uring__sync_cancel_reg__set_timeout_tv_nsec(value a_tv_nsec, value a_s) {
    hemlock__basis__os__c__liburing__io_uring__sync_cancel_reg__of_value(a_s)->timeout.tv_nsec = (__s64)Int64_val(a_tv_nsec);
    return Val_unit;
}

CAMLprim value
hemlock__basis__os__c__liburing__io_uring__sync_cancel_reg__set_opcode(value a_opcode, value a_s) {
    hemlock__basis__os__c__liburing__io_uring__sync_cancel_reg__of_value(a_s)->opcode = (__u8)Int64_val(a_opcode);
    return Val_unit;
}

/*****************************************************************************
 * Io_uring_file_index_range (struct io_uring_file_index_range)
 *****************************************************************************/

static struct custom_operations hemlock__basis__os__c__liburing__io_uring__file_index_range__ops = {
    "hemlock__basis__os__c__liburing__io_uring__file_index_range",
    custom_finalize_default,
    custom_compare_default,
    custom_hash_default,
    custom_serialize_default,
    custom_deserialize_default,
    custom_compare_ext_default,
    custom_fixed_length_default
};

static struct io_uring_file_index_range *hemlock__basis__os__c__liburing__io_uring__file_index_range__of_value(value v) {
    return (struct io_uring_file_index_range *)Data_custom_val(v);
}

CAMLprim value
hemlock__basis__os__c__liburing__io_uring__file_index_range__make(value unit) {
    CAMLparam1(unit);
    value v = caml_alloc_custom(
        &hemlock__basis__os__c__liburing__io_uring__file_index_range__ops,
        sizeof(struct io_uring_file_index_range), 0, 1);
    memset(Data_custom_val(v), 0, sizeof(struct io_uring_file_index_range));
    CAMLreturn(v);
}

CAMLprim value
hemlock__basis__os__c__liburing__io_uring__file_index_range__set_off(value a_off, value a_s) {
    hemlock__basis__os__c__liburing__io_uring__file_index_range__of_value(a_s)->off = (__u32)Int64_val(a_off);
    return Val_unit;
}

CAMLprim value
hemlock__basis__os__c__liburing__io_uring__file_index_range__set_len(value a_len, value a_s) {
    hemlock__basis__os__c__liburing__io_uring__file_index_range__of_value(a_s)->len = (__u32)Int64_val(a_len);
    return Val_unit;
}

/*****************************************************************************
 * Io_uring_region_desc (struct io_uring_region_desc)
 *****************************************************************************/

static struct custom_operations hemlock__basis__os__c__liburing__io_uring__region_desc__ops = {
    "hemlock__basis__os__c__liburing__io_uring__region_desc",
    custom_finalize_default,
    custom_compare_default,
    custom_hash_default,
    custom_serialize_default,
    custom_deserialize_default,
    custom_compare_ext_default,
    custom_fixed_length_default
};

static struct io_uring_region_desc *hemlock__basis__os__c__liburing__io_uring__region_desc__of_value(value v) {
    return (struct io_uring_region_desc *)Data_custom_val(v);
}

CAMLprim value
hemlock__basis__os__c__liburing__io_uring__region_desc__make(value unit) {
    CAMLparam1(unit);
    value v = caml_alloc_custom(
        &hemlock__basis__os__c__liburing__io_uring__region_desc__ops,
        sizeof(struct io_uring_region_desc), 0, 1);
    memset(Data_custom_val(v), 0, sizeof(struct io_uring_region_desc));
    CAMLreturn(v);
}

CAMLprim value
hemlock__basis__os__c__liburing__io_uring__region_desc__set_user_addr(value a_user_addr, value a_s) {
    hemlock__basis__os__c__liburing__io_uring__region_desc__of_value(a_s)->user_addr = (__u64)Int64_val(a_user_addr);
    return Val_unit;
}

CAMLprim value
hemlock__basis__os__c__liburing__io_uring__region_desc__set_size(value a_size, value a_s) {
    hemlock__basis__os__c__liburing__io_uring__region_desc__of_value(a_s)->size = (__u64)Int64_val(a_size);
    return Val_unit;
}

CAMLprim value
hemlock__basis__os__c__liburing__io_uring__region_desc__set_flags(value a_flags, value a_s) {
    hemlock__basis__os__c__liburing__io_uring__region_desc__of_value(a_s)->flags = (__u32)Int64_val(a_flags);
    return Val_unit;
}

CAMLprim value
hemlock__basis__os__c__liburing__io_uring__region_desc__id(value a_s) {
    __u32 v = hemlock__basis__os__c__liburing__io_uring__region_desc__of_value(a_s)->id;
    return caml_copy_int64(v);
}

CAMLprim value
hemlock__basis__os__c__liburing__io_uring__region_desc__mmap_offset(value a_s) {
    __u64 v = hemlock__basis__os__c__liburing__io_uring__region_desc__of_value(a_s)->mmap_offset;
    return caml_copy_int64(v);
}

CAMLprim value
hemlock__basis__os__c__liburing__io_uring__region_desc__addr(value a_s) {
    return caml_copy_int64((uint64_t)(uintptr_t)Data_custom_val(a_s));
}

/*****************************************************************************
 * Io_uring_mem_region_reg (struct io_uring_mem_region_reg)
 *****************************************************************************/

static struct custom_operations hemlock__basis__os__c__liburing__io_uring__mem_region_reg__ops = {
    "hemlock__basis__os__c__liburing__io_uring__mem_region_reg",
    custom_finalize_default,
    custom_compare_default,
    custom_hash_default,
    custom_serialize_default,
    custom_deserialize_default,
    custom_compare_ext_default,
    custom_fixed_length_default
};

static struct io_uring_mem_region_reg *hemlock__basis__os__c__liburing__io_uring__mem_region_reg__of_value(value v) {
    return (struct io_uring_mem_region_reg *)Data_custom_val(v);
}

CAMLprim value
hemlock__basis__os__c__liburing__io_uring__mem_region_reg__make(value unit) {
    CAMLparam1(unit);
    value v = caml_alloc_custom(
        &hemlock__basis__os__c__liburing__io_uring__mem_region_reg__ops,
        sizeof(struct io_uring_mem_region_reg), 0, 1);
    memset(Data_custom_val(v), 0, sizeof(struct io_uring_mem_region_reg));
    CAMLreturn(v);
}

CAMLprim value
hemlock__basis__os__c__liburing__io_uring__mem_region_reg__set_region_uptr(value a_region_uptr, value a_s) {
    hemlock__basis__os__c__liburing__io_uring__mem_region_reg__of_value(a_s)->region_uptr = (__u64)Int64_val(a_region_uptr);
    return Val_unit;
}

CAMLprim value
hemlock__basis__os__c__liburing__io_uring__mem_region_reg__set_flags(value a_flags, value a_s) {
    hemlock__basis__os__c__liburing__io_uring__mem_region_reg__of_value(a_s)->flags = (__u64)Int64_val(a_flags);
    return Val_unit;
}

/*****************************************************************************
 * Io_uring_zcrx_area_reg (struct io_uring_zcrx_area_reg)
 *****************************************************************************/

static struct custom_operations hemlock__basis__os__c__liburing__io_uring__zcrx_area_reg__ops = {
    "hemlock__basis__os__c__liburing__io_uring__zcrx_area_reg",
    custom_finalize_default,
    custom_compare_default,
    custom_hash_default,
    custom_serialize_default,
    custom_deserialize_default,
    custom_compare_ext_default,
    custom_fixed_length_default
};

static struct io_uring_zcrx_area_reg *hemlock__basis__os__c__liburing__io_uring__zcrx_area_reg__of_value(value v) {
    return (struct io_uring_zcrx_area_reg *)Data_custom_val(v);
}

CAMLprim value
hemlock__basis__os__c__liburing__io_uring__zcrx_area_reg__make(value unit) {
    CAMLparam1(unit);
    value v = caml_alloc_custom(
        &hemlock__basis__os__c__liburing__io_uring__zcrx_area_reg__ops,
        sizeof(struct io_uring_zcrx_area_reg), 0, 1);
    memset(Data_custom_val(v), 0, sizeof(struct io_uring_zcrx_area_reg));
    CAMLreturn(v);
}

CAMLprim value
hemlock__basis__os__c__liburing__io_uring__zcrx_area_reg__set_addr(value a_addr, value a_s) {
    hemlock__basis__os__c__liburing__io_uring__zcrx_area_reg__of_value(a_s)->addr = (__u64)Int64_val(a_addr);
    return Val_unit;
}

CAMLprim value
hemlock__basis__os__c__liburing__io_uring__zcrx_area_reg__set_len(value a_len, value a_s) {
    hemlock__basis__os__c__liburing__io_uring__zcrx_area_reg__of_value(a_s)->len = (__u64)Int64_val(a_len);
    return Val_unit;
}

CAMLprim value
hemlock__basis__os__c__liburing__io_uring__zcrx_area_reg__set_flags(value a_flags, value a_s) {
    hemlock__basis__os__c__liburing__io_uring__zcrx_area_reg__of_value(a_s)->flags = (__u32)Int64_val(a_flags);
    return Val_unit;
}

CAMLprim value
hemlock__basis__os__c__liburing__io_uring__zcrx_area_reg__set_dmabuf_fd(value a_dmabuf_fd, value a_s) {
    hemlock__basis__os__c__liburing__io_uring__zcrx_area_reg__of_value(a_s)->dmabuf_fd = (__u32)Int64_val(a_dmabuf_fd);
    return Val_unit;
}

CAMLprim value
hemlock__basis__os__c__liburing__io_uring__zcrx_area_reg__rq_area_token(value a_s) {
    __u64 v = hemlock__basis__os__c__liburing__io_uring__zcrx_area_reg__of_value(a_s)->rq_area_token;
    return caml_copy_int64(v);
}

CAMLprim value
hemlock__basis__os__c__liburing__io_uring__zcrx_area_reg__addr_of(value a_s) {
    return caml_copy_int64((uint64_t)(uintptr_t)Data_custom_val(a_s));
}

/*****************************************************************************
 * Io_uring_zcrx_ifq_reg (struct io_uring_zcrx_ifq_reg)
 *****************************************************************************/

static struct custom_operations hemlock__basis__os__c__liburing__io_uring__zcrx_ifq_reg__ops = {
    "hemlock__basis__os__c__liburing__io_uring__zcrx_ifq_reg",
    custom_finalize_default,
    custom_compare_default,
    custom_hash_default,
    custom_serialize_default,
    custom_deserialize_default,
    custom_compare_ext_default,
    custom_fixed_length_default
};

static struct io_uring_zcrx_ifq_reg *hemlock__basis__os__c__liburing__io_uring__zcrx_ifq_reg__of_value(value v) {
    return (struct io_uring_zcrx_ifq_reg *)Data_custom_val(v);
}

CAMLprim value
hemlock__basis__os__c__liburing__io_uring__zcrx_ifq_reg__make(value unit) {
    CAMLparam1(unit);
    value v = caml_alloc_custom(
        &hemlock__basis__os__c__liburing__io_uring__zcrx_ifq_reg__ops,
        sizeof(struct io_uring_zcrx_ifq_reg), 0, 1);
    memset(Data_custom_val(v), 0, sizeof(struct io_uring_zcrx_ifq_reg));
    CAMLreturn(v);
}

CAMLprim value
hemlock__basis__os__c__liburing__io_uring__zcrx_ifq_reg__set_if_idx(value a_if_idx, value a_s) {
    hemlock__basis__os__c__liburing__io_uring__zcrx_ifq_reg__of_value(a_s)->if_idx = (__u32)Int64_val(a_if_idx);
    return Val_unit;
}

CAMLprim value
hemlock__basis__os__c__liburing__io_uring__zcrx_ifq_reg__set_if_rxq(value a_if_rxq, value a_s) {
    hemlock__basis__os__c__liburing__io_uring__zcrx_ifq_reg__of_value(a_s)->if_rxq = (__u32)Int64_val(a_if_rxq);
    return Val_unit;
}

CAMLprim value
hemlock__basis__os__c__liburing__io_uring__zcrx_ifq_reg__set_rq_entries(value a_rq_entries, value a_s) {
    hemlock__basis__os__c__liburing__io_uring__zcrx_ifq_reg__of_value(a_s)->rq_entries = (__u32)Int64_val(a_rq_entries);
    return Val_unit;
}

CAMLprim value
hemlock__basis__os__c__liburing__io_uring__zcrx_ifq_reg__set_flags(value a_flags, value a_s) {
    hemlock__basis__os__c__liburing__io_uring__zcrx_ifq_reg__of_value(a_s)->flags = (__u32)Int64_val(a_flags);
    return Val_unit;
}

CAMLprim value
hemlock__basis__os__c__liburing__io_uring__zcrx_ifq_reg__set_area_ptr(value a_area_ptr, value a_s) {
    hemlock__basis__os__c__liburing__io_uring__zcrx_ifq_reg__of_value(a_s)->area_ptr = (__u64)Int64_val(a_area_ptr);
    return Val_unit;
}

CAMLprim value
hemlock__basis__os__c__liburing__io_uring__zcrx_ifq_reg__set_region_ptr(value a_region_ptr, value a_s) {
    hemlock__basis__os__c__liburing__io_uring__zcrx_ifq_reg__of_value(a_s)->region_ptr = (__u64)Int64_val(a_region_ptr);
    return Val_unit;
}

CAMLprim value
hemlock__basis__os__c__liburing__io_uring__zcrx_ifq_reg__zcrx_id(value a_s) {
    __u32 v = hemlock__basis__os__c__liburing__io_uring__zcrx_ifq_reg__of_value(a_s)->zcrx_id;
    return caml_copy_int64(v);
}

CAMLprim value
hemlock__basis__os__c__liburing__io_uring__zcrx_ifq_reg__offsets_head(value a_s) {
    __u32 v = hemlock__basis__os__c__liburing__io_uring__zcrx_ifq_reg__of_value(a_s)->offsets.head;
    return caml_copy_int64(v);
}

CAMLprim value
hemlock__basis__os__c__liburing__io_uring__zcrx_ifq_reg__offsets_tail(value a_s) {
    __u32 v = hemlock__basis__os__c__liburing__io_uring__zcrx_ifq_reg__of_value(a_s)->offsets.tail;
    return caml_copy_int64(v);
}

CAMLprim value
hemlock__basis__os__c__liburing__io_uring__zcrx_ifq_reg__offsets_rqes(value a_s) {
    __u32 v = hemlock__basis__os__c__liburing__io_uring__zcrx_ifq_reg__of_value(a_s)->offsets.rqes;
    return caml_copy_int64(v);
}

/*****************************************************************************
 * Io_uring_getevents_arg (struct io_uring_getevents_arg)
 *****************************************************************************/

static struct custom_operations hemlock__basis__os__c__liburing__io_uring__getevents_arg__ops = {
    "hemlock__basis__os__c__liburing__io_uring__getevents_arg",
    custom_finalize_default,
    custom_compare_default,
    custom_hash_default,
    custom_serialize_default,
    custom_deserialize_default,
    custom_compare_ext_default,
    custom_fixed_length_default
};

static struct io_uring_getevents_arg *hemlock__basis__os__c__liburing__io_uring__getevents_arg__of_value(value v) {
    return (struct io_uring_getevents_arg *)Data_custom_val(v);
}

CAMLprim value
hemlock__basis__os__c__liburing__io_uring__getevents_arg__make(value unit) {
    CAMLparam1(unit);
    value v = caml_alloc_custom(
        &hemlock__basis__os__c__liburing__io_uring__getevents_arg__ops,
        sizeof(struct io_uring_getevents_arg), 0, 1);
    memset(Data_custom_val(v), 0, sizeof(struct io_uring_getevents_arg));
    CAMLreturn(v);
}

CAMLprim value
hemlock__basis__os__c__liburing__io_uring__getevents_arg__set_sigmask(value a_sigmask, value a_s) {
    hemlock__basis__os__c__liburing__io_uring__getevents_arg__of_value(a_s)->sigmask = (__u64)Int64_val(a_sigmask);
    return Val_unit;
}

CAMLprim value
hemlock__basis__os__c__liburing__io_uring__getevents_arg__set_sigmask_sz(value a_sigmask_sz, value a_s) {
    hemlock__basis__os__c__liburing__io_uring__getevents_arg__of_value(a_s)->sigmask_sz = (__u32)Int64_val(a_sigmask_sz);
    return Val_unit;
}

CAMLprim value
hemlock__basis__os__c__liburing__io_uring__getevents_arg__set_min_wait_usec(value a_min_wait_usec, value a_s) {
    hemlock__basis__os__c__liburing__io_uring__getevents_arg__of_value(a_s)->min_wait_usec = (__u32)Int64_val(a_min_wait_usec);
    return Val_unit;
}

CAMLprim value
hemlock__basis__os__c__liburing__io_uring__getevents_arg__set_ts(value a_ts, value a_s) {
    hemlock__basis__os__c__liburing__io_uring__getevents_arg__of_value(a_s)->ts = (__u64)Int64_val(a_ts);
    return Val_unit;
}

/*****************************************************************************
 * Io_uring_reg_wait (struct io_uring_reg_wait)
 *****************************************************************************/

static struct custom_operations hemlock__basis__os__c__liburing__io_uring__reg_wait__ops = {
    "hemlock__basis__os__c__liburing__io_uring__reg_wait",
    custom_finalize_default,
    custom_compare_default,
    custom_hash_default,
    custom_serialize_default,
    custom_deserialize_default,
    custom_compare_ext_default,
    custom_fixed_length_default
};

static struct io_uring_reg_wait *hemlock__basis__os__c__liburing__io_uring__reg_wait__of_value(value v) {
    return (struct io_uring_reg_wait *)Data_custom_val(v);
}

CAMLprim value
hemlock__basis__os__c__liburing__io_uring__reg_wait__make(value unit) {
    CAMLparam1(unit);
    value v = caml_alloc_custom(
        &hemlock__basis__os__c__liburing__io_uring__reg_wait__ops,
        sizeof(struct io_uring_reg_wait), 0, 1);
    memset(Data_custom_val(v), 0, sizeof(struct io_uring_reg_wait));
    CAMLreturn(v);
}

CAMLprim value
hemlock__basis__os__c__liburing__io_uring__reg_wait__set_ts_tv_sec(value a_tv_sec, value a_s) {
    hemlock__basis__os__c__liburing__io_uring__reg_wait__of_value(a_s)->ts.tv_sec = (__s64)Int64_val(a_tv_sec);
    return Val_unit;
}

CAMLprim value
hemlock__basis__os__c__liburing__io_uring__reg_wait__set_ts_tv_nsec(value a_tv_nsec, value a_s) {
    hemlock__basis__os__c__liburing__io_uring__reg_wait__of_value(a_s)->ts.tv_nsec = (__s64)Int64_val(a_tv_nsec);
    return Val_unit;
}

CAMLprim value
hemlock__basis__os__c__liburing__io_uring__reg_wait__set_min_wait_usec(value a_min_wait_usec, value a_s) {
    hemlock__basis__os__c__liburing__io_uring__reg_wait__of_value(a_s)->min_wait_usec = (__u32)Int64_val(a_min_wait_usec);
    return Val_unit;
}

CAMLprim value
hemlock__basis__os__c__liburing__io_uring__reg_wait__set_flags(value a_flags, value a_s) {
    hemlock__basis__os__c__liburing__io_uring__reg_wait__of_value(a_s)->flags = (__u32)Int64_val(a_flags);
    return Val_unit;
}

CAMLprim value
hemlock__basis__os__c__liburing__io_uring__reg_wait__set_sigmask(value a_sigmask, value a_s) {
    hemlock__basis__os__c__liburing__io_uring__reg_wait__of_value(a_s)->sigmask = (__u64)Int64_val(a_sigmask);
    return Val_unit;
}

CAMLprim value
hemlock__basis__os__c__liburing__io_uring__reg_wait__set_sigmask_sz(value a_sigmask_sz, value a_s) {
    hemlock__basis__os__c__liburing__io_uring__reg_wait__of_value(a_s)->sigmask_sz = (__u32)Int64_val(a_sigmask_sz);
    return Val_unit;
}

/*****************************************************************************
 * Io_uring_recvmsg_out (struct io_uring_recvmsg_out)
 *****************************************************************************/

static struct custom_operations hemlock__basis__os__c__liburing__io_uring__recvmsg_out__ops = {
    "hemlock__basis__os__c__liburing__io_uring__recvmsg_out",
    custom_finalize_default,
    custom_compare_default,
    custom_hash_default,
    custom_serialize_default,
    custom_deserialize_default,
    custom_compare_ext_default,
    custom_fixed_length_default
};

static struct io_uring_recvmsg_out *hemlock__basis__os__c__liburing__io_uring__recvmsg_out__of_value(value v) {
    return *((struct io_uring_recvmsg_out **)Data_custom_val(v));
}

CAMLprim value
hemlock__basis__os__c__liburing__io_uring__recvmsg_out__of_buf(value a_buf) {
    CAMLparam1(a_buf);
    value v = caml_alloc_custom(
        &hemlock__basis__os__c__liburing__io_uring__recvmsg_out__ops,
        sizeof(struct io_uring_recvmsg_out *), 0, 1);
    *((struct io_uring_recvmsg_out **)Data_custom_val(v)) =
        (struct io_uring_recvmsg_out *)Bytes_val(a_buf);
    CAMLreturn(v);
}

CAMLprim value
hemlock__basis__os__c__liburing__io_uring__recvmsg_out__namelen(value a_s) {
    __u32 v = hemlock__basis__os__c__liburing__io_uring__recvmsg_out__of_value(a_s)->namelen;
    return caml_copy_int64(v);
}

CAMLprim value
hemlock__basis__os__c__liburing__io_uring__recvmsg_out__controllen(value a_s) {
    __u32 v = hemlock__basis__os__c__liburing__io_uring__recvmsg_out__of_value(a_s)->controllen;
    return caml_copy_int64(v);
}

CAMLprim value
hemlock__basis__os__c__liburing__io_uring__recvmsg_out__payloadlen(value a_s) {
    __u32 v = hemlock__basis__os__c__liburing__io_uring__recvmsg_out__of_value(a_s)->payloadlen;
    return caml_copy_int64(v);
}

CAMLprim value
hemlock__basis__os__c__liburing__io_uring__recvmsg_out__flags(value a_s) {
    __u32 v = hemlock__basis__os__c__liburing__io_uring__recvmsg_out__of_value(a_s)->flags;
    return caml_copy_int64(v);
}

/*****************************************************************************
 * Io_uring_zcrx_rqe (struct io_uring_zcrx_rqe)
 *****************************************************************************/

static struct custom_operations hemlock__basis__os__c__liburing__io_uring__zcrx_rqe__ops = {
    "hemlock__basis__os__c__liburing__io_uring__zcrx_rqe",
    custom_finalize_default,
    custom_compare_default,
    custom_hash_default,
    custom_serialize_default,
    custom_deserialize_default,
    custom_compare_ext_default,
    custom_fixed_length_default
};

static struct io_uring_zcrx_rqe *hemlock__basis__os__c__liburing__io_uring__zcrx_rqe__of_value(value v) {
    return (struct io_uring_zcrx_rqe *)Data_custom_val(v);
}

CAMLprim value
hemlock__basis__os__c__liburing__io_uring__zcrx_rqe__make(value unit) {
    CAMLparam1(unit);
    value v = caml_alloc_custom(
        &hemlock__basis__os__c__liburing__io_uring__zcrx_rqe__ops,
        sizeof(struct io_uring_zcrx_rqe), 0, 1);
    memset(Data_custom_val(v), 0, sizeof(struct io_uring_zcrx_rqe));
    CAMLreturn(v);
}

CAMLprim value
hemlock__basis__os__c__liburing__io_uring__zcrx_rqe__set_off(value a_off, value a_s) {
    hemlock__basis__os__c__liburing__io_uring__zcrx_rqe__of_value(a_s)->off = (__u64)Int64_val(a_off);
    return Val_unit;
}

CAMLprim value
hemlock__basis__os__c__liburing__io_uring__zcrx_rqe__set_len(value a_len, value a_s) {
    hemlock__basis__os__c__liburing__io_uring__zcrx_rqe__of_value(a_s)->len = (__u32)Int64_val(a_len);
    return Val_unit;
}

CAMLprim value
hemlock__basis__os__c__liburing__io_uring__zcrx_rqe__off(value a_s) {
    __u64 v = hemlock__basis__os__c__liburing__io_uring__zcrx_rqe__of_value(a_s)->off;
    return caml_copy_int64(v);
}

CAMLprim value
hemlock__basis__os__c__liburing__io_uring__zcrx_rqe__len(value a_s) {
    __u32 v = hemlock__basis__os__c__liburing__io_uring__zcrx_rqe__of_value(a_s)->len;
    return caml_copy_int64(v);
}

/*****************************************************************************
 * Io_uring_zcrx_cqe (struct io_uring_zcrx_cqe)
 *****************************************************************************/

static struct custom_operations hemlock__basis__os__c__liburing__io_uring__zcrx_cqe__ops = {
    "hemlock__basis__os__c__liburing__io_uring__zcrx_cqe",
    custom_finalize_default,
    custom_compare_default,
    custom_hash_default,
    custom_serialize_default,
    custom_deserialize_default,
    custom_compare_ext_default,
    custom_fixed_length_default
};

static struct io_uring_zcrx_cqe *hemlock__basis__os__c__liburing__io_uring__zcrx_cqe__of_value(value v) {
    return (struct io_uring_zcrx_cqe *)Data_custom_val(v);
}

CAMLprim value
hemlock__basis__os__c__liburing__io_uring__zcrx_cqe__make(value unit) {
    CAMLparam1(unit);
    value v = caml_alloc_custom(
        &hemlock__basis__os__c__liburing__io_uring__zcrx_cqe__ops,
        sizeof(struct io_uring_zcrx_cqe), 0, 1);
    memset(Data_custom_val(v), 0, sizeof(struct io_uring_zcrx_cqe));
    CAMLreturn(v);
}

CAMLprim value
hemlock__basis__os__c__liburing__io_uring__zcrx_cqe__set_off(value a_off, value a_s) {
    hemlock__basis__os__c__liburing__io_uring__zcrx_cqe__of_value(a_s)->off = (__u64)Int64_val(a_off);
    return Val_unit;
}

CAMLprim value
hemlock__basis__os__c__liburing__io_uring__zcrx_cqe__off(value a_s) {
    __u64 v = hemlock__basis__os__c__liburing__io_uring__zcrx_cqe__of_value(a_s)->off;
    return caml_copy_int64(v);
}

/*****************************************************************************
 * Io_uring (struct io_uring)
 *****************************************************************************/

static void hemlock__basis__os__c__liburing__io_uring__finalize(value v) {
    struct io_uring *ring = *((struct io_uring **)Data_custom_val(v));
    if (ring != NULL) {
        io_uring_queue_exit(ring);
        free(ring);
        *((struct io_uring **)Data_custom_val(v)) = NULL;
    }
}

static struct custom_operations hemlock__basis__os__c__liburing__io_uring__ops = {
    "hemlock__basis__os__c__liburing__io_uring",
    hemlock__basis__os__c__liburing__io_uring__finalize,
    custom_compare_default,
    custom_hash_default,
    custom_serialize_default,
    custom_deserialize_default,
    custom_compare_ext_default,
    custom_fixed_length_default
};

static value hemlock__basis__os__c__liburing__io_uring__alloc(struct io_uring *ring) {
    value v = caml_alloc_custom(
        &hemlock__basis__os__c__liburing__io_uring__ops, sizeof(struct io_uring *), 0, 1);
    *((struct io_uring **)Data_custom_val(v)) = ring;
    return v;
}

static struct io_uring *hemlock__basis__os__c__liburing__io_uring__of_value(value v) {
    return *((struct io_uring **)Data_custom_val(v));
}

/* val queue_init: entries -> flags -> (t, int) result
 *
 * Allocates and initialises a struct io_uring on the heap.
 * Returns Ok ring or Error errno (positive). */
CAMLprim value
hemlock__basis__os__c__liburing__io_uring__queue_init(value a_entries, value a_flags) {
    CAMLparam2(a_entries, a_flags);
    CAMLlocal2(v_ring, v_result);

    struct io_uring *ring = malloc(sizeof(struct io_uring));
    if (ring == NULL) {
        v_result = caml_alloc(1, 1);
        Store_field(v_result, 0, Val_int(12 /* ENOMEM */));
        CAMLreturn(v_result);
    }

    int ret = io_uring_queue_init(Int64_val(a_entries), ring, Int64_val(a_flags));
    if (ret < 0) {
        free(ring);
        v_result = caml_alloc(1, 1);
        Store_field(v_result, 0, Val_int(-ret));
        CAMLreturn(v_result);
    }

    v_ring = hemlock__basis__os__c__liburing__io_uring__alloc(ring);
    v_result = caml_alloc(1, 0);
    Store_field(v_result, 0, v_ring);
    CAMLreturn(v_result);
}

/* val res: t -> (int, Errno.errno) result */
CAMLprim value
hemlock__basis__os__c__liburing__io_uring__cqe__res(value a_cqe) {
    CAMLparam1(a_cqe);
    CAMLlocal1(v_result);
    struct io_uring_cqe *cqe = hemlock__basis__os__c__liburing__io_uring__cqe__of_value(a_cqe);
    int res = cqe->res;
    if (res < 0) {
        v_result = caml_alloc(1, 1);
        Store_field(v_result, 0, Val_int(-res));
    } else {
        v_result = caml_alloc(1, 0);
        Store_field(v_result, 0, caml_copy_int64(res));
    }
    CAMLreturn(v_result);
}

/* val flags: t -> flags */
CAMLprim value
hemlock__basis__os__c__liburing__io_uring__cqe__flags(value a_cqe) {
    struct io_uring_cqe *cqe = hemlock__basis__os__c__liburing__io_uring__cqe__of_value(a_cqe);
    __u32 flags = cqe->flags;
    return caml_copy_int64(flags);
}

/* val get_data64: t -> user_data */
CAMLprim value
hemlock__basis__os__c__liburing__io_uring__cqe__get_data64(value a_cqe) {
    struct io_uring_cqe *cqe = hemlock__basis__os__c__liburing__io_uring__cqe__of_value(a_cqe);
    uint64_t data = io_uring_cqe_get_data64(cqe);
    return caml_copy_int64(data);
}

/*****************************************************************************
 * Io_uring continued
 *****************************************************************************/

/* val get_sqe: t -> Io_uring_sqe.t option */
CAMLprim value
hemlock__basis__os__c__liburing__io_uring__get_sqe(value a_ring) {
    CAMLparam1(a_ring);
    CAMLlocal2(v_sqe, v_some);

    struct io_uring *ring = hemlock__basis__os__c__liburing__io_uring__of_value(a_ring);
    struct io_uring_sqe *sqe = io_uring_get_sqe(ring);
    if (sqe == NULL) {
        CAMLreturn(Val_int(0)); /* None */
    }
    v_sqe = hemlock__basis__os__c__liburing__io_uring__sqe__alloc(sqe);
    v_some = caml_alloc(1, 0);
    Store_field(v_some, 0, v_sqe);
    CAMLreturn(v_some);
}

/* val submit: t -> (int, int) result */
CAMLprim value
hemlock__basis__os__c__liburing__io_uring__submit(value a_ring) {
    CAMLparam1(a_ring);
    CAMLlocal1(v_result);

    struct io_uring *ring = hemlock__basis__os__c__liburing__io_uring__of_value(a_ring);
    int ret = io_uring_submit(ring);
    if (ret < 0) {
        v_result = caml_alloc(1, 1);
        Store_field(v_result, 0, Val_int(-ret));
    } else {
        v_result = caml_alloc(1, 0);
        Store_field(v_result, 0, caml_copy_int64(ret));
    }
    CAMLreturn(v_result);
}

/* val submit_and_wait: wait_nr -> t -> (int, int) result */
CAMLprim value
hemlock__basis__os__c__liburing__io_uring__submit_and_wait(value a_wait_nr, value a_ring) {
    CAMLparam2(a_wait_nr, a_ring);
    CAMLlocal1(v_result);

    struct io_uring *ring = hemlock__basis__os__c__liburing__io_uring__of_value(a_ring);
    int ret = io_uring_submit_and_wait(ring, Int64_val(a_wait_nr));
    if (ret < 0) {
        v_result = caml_alloc(1, 1);
        Store_field(v_result, 0, Val_int(-ret));
    } else {
        v_result = caml_alloc(1, 0);
        Store_field(v_result, 0, caml_copy_int64(ret));
    }
    CAMLreturn(v_result);
}

/* val wait_cqe: t -> (Io_uring_cqe.t, int) result */
CAMLprim value
hemlock__basis__os__c__liburing__io_uring__wait_cqe(value a_ring) {
    CAMLparam1(a_ring);
    CAMLlocal2(v_cqe, v_result);

    struct io_uring *ring = hemlock__basis__os__c__liburing__io_uring__of_value(a_ring);
    struct io_uring_cqe *cqe = NULL;
    int ret = io_uring_wait_cqe(ring, &cqe);
    if (ret < 0) {
        v_result = caml_alloc(1, 1);
        Store_field(v_result, 0, Val_int(-ret));
    } else {
        v_cqe = hemlock__basis__os__c__liburing__io_uring__cqe__alloc(cqe);
        v_result = caml_alloc(1, 0);
        Store_field(v_result, 0, v_cqe);
    }
    CAMLreturn(v_result);
}

/* val peek_cqe: t -> (Io_uring_cqe.t, int) result */
CAMLprim value
hemlock__basis__os__c__liburing__io_uring__peek_cqe(value a_ring) {
    CAMLparam1(a_ring);
    CAMLlocal2(v_cqe, v_result);

    struct io_uring *ring = hemlock__basis__os__c__liburing__io_uring__of_value(a_ring);
    struct io_uring_cqe *cqe = NULL;
    int ret = io_uring_peek_cqe(ring, &cqe);
    if (ret < 0) {
        v_result = caml_alloc(1, 1);
        Store_field(v_result, 0, Val_int(-ret));
    } else {
        v_cqe = hemlock__basis__os__c__liburing__io_uring__cqe__alloc(cqe);
        v_result = caml_alloc(1, 0);
        Store_field(v_result, 0, v_cqe);
    }
    CAMLreturn(v_result);
}

/* val cqe_seen: Io_uring_cqe.t -> t -> unit */
CAMLprim value
hemlock__basis__os__c__liburing__io_uring__cqe__seen(value a_cqe, value a_ring) {
    CAMLparam2(a_cqe, a_ring);
    struct io_uring *ring = hemlock__basis__os__c__liburing__io_uring__of_value(a_ring);
    struct io_uring_cqe *cqe = hemlock__basis__os__c__liburing__io_uring__cqe__of_value(a_cqe);
    io_uring_cqe_seen(ring, cqe);
    CAMLreturn(Val_unit);
}

/* val sq_ready: t -> int */
CAMLprim value
hemlock__basis__os__c__liburing__io_uring__sq_ready(value a_ring) {
    struct io_uring *ring = hemlock__basis__os__c__liburing__io_uring__of_value(a_ring);
    unsigned int n = io_uring_sq_ready(ring);
    return caml_copy_int64(n);
}

/* val cq_ready: t -> int */
CAMLprim value
hemlock__basis__os__c__liburing__io_uring__cq_ready(value a_ring) {
    struct io_uring *ring = hemlock__basis__os__c__liburing__io_uring__of_value(a_ring);
    unsigned int n = io_uring_cq_ready(ring);
    return caml_copy_int64(n);
}

/*****************************************************************************
 * Io_uring_sqe operations
 *****************************************************************************/

/* val set_data64: user_data -> t -> unit */
CAMLprim value
hemlock__basis__os__c__liburing__io_uring__sqe__set_data64(value a_data, value a_sqe) {
    CAMLparam2(a_data, a_sqe);
    struct io_uring_sqe *sqe = hemlock__basis__os__c__liburing__io_uring__sqe__of_value(a_sqe);
    io_uring_sqe_set_data64(sqe, (uint64_t)Int64_val(a_data));
    CAMLreturn(Val_unit);
}

/* val prep_nop: t -> unit */
CAMLprim value
hemlock__basis__os__c__liburing__io_uring__sqe__prep_nop(value a_sqe) {
    CAMLparam1(a_sqe);
    struct io_uring_sqe *sqe = hemlock__basis__os__c__liburing__io_uring__sqe__of_value(a_sqe);
    io_uring_prep_nop(sqe);
    CAMLreturn(Val_unit);
}

/* val prep_read: offset -> nbytes -> buf -> fd -> t -> unit */
CAMLprim value
hemlock__basis__os__c__liburing__io_uring__sqe__prep_read(
    value a_offset, value a_nbytes, value a_buf, value a_fd, value a_sqe) {
    CAMLparam5(a_offset, a_nbytes, a_buf, a_fd, a_sqe);
    struct io_uring_sqe *sqe = hemlock__basis__os__c__liburing__io_uring__sqe__of_value(a_sqe);
    io_uring_prep_read(sqe, Int64_val(a_fd),
        Bytes_val(a_buf), Int64_val(a_nbytes), Int64_val(a_offset));
    CAMLreturn(Val_unit);
}

/* val prep_write: offset -> nbytes -> buf -> fd -> t -> unit */
CAMLprim value
hemlock__basis__os__c__liburing__io_uring__sqe__prep_write(
    value a_offset, value a_nbytes, value a_buf, value a_fd, value a_sqe) {
    CAMLparam5(a_offset, a_nbytes, a_buf, a_fd, a_sqe);
    struct io_uring_sqe *sqe = hemlock__basis__os__c__liburing__io_uring__sqe__of_value(a_sqe);
    io_uring_prep_write(sqe, Int64_val(a_fd),
        Bytes_val(a_buf), Int64_val(a_nbytes), Int64_val(a_offset));
    CAMLreturn(Val_unit);
}

/* val prep_openat: mode -> flags -> path -> dfd -> t -> unit */
CAMLprim value
hemlock__basis__os__c__liburing__io_uring__sqe__prep_openat(
    value a_mode, value a_flags, value a_path, value a_dfd, value a_sqe) {
    CAMLparam5(a_mode, a_flags, a_path, a_dfd, a_sqe);
    struct io_uring_sqe *sqe = hemlock__basis__os__c__liburing__io_uring__sqe__of_value(a_sqe);
    io_uring_prep_openat(sqe, Int64_val(a_dfd),
        String_val(a_path), Int64_val(a_flags), Int64_val(a_mode));
    CAMLreturn(Val_unit);
}

/* val prep_close: fd -> t -> unit */
CAMLprim value
hemlock__basis__os__c__liburing__io_uring__sqe__prep_close(value a_fd, value a_sqe) {
    CAMLparam2(a_fd, a_sqe);
    struct io_uring_sqe *sqe = hemlock__basis__os__c__liburing__io_uring__sqe__of_value(a_sqe);
    io_uring_prep_close(sqe, Int64_val(a_fd));
    CAMLreturn(Val_unit);
}

/* val prep_fsync: fsync_flags -> fd -> t -> unit */
CAMLprim value
hemlock__basis__os__c__liburing__io_uring__sqe__prep_fsync(value a_fsync_flags, value a_fd, value a_sqe) {
    CAMLparam3(a_fsync_flags, a_fd, a_sqe);
    struct io_uring_sqe *sqe = hemlock__basis__os__c__liburing__io_uring__sqe__of_value(a_sqe);
    io_uring_prep_fsync(sqe, Int64_val(a_fd), Int64_val(a_fsync_flags));
    CAMLreturn(Val_unit);
}

/* val prep_poll_add: poll_mask -> fd -> t -> unit */
CAMLprim value
hemlock__basis__os__c__liburing__io_uring__sqe__prep_poll_add(value a_poll_mask, value a_fd, value a_sqe) {
    CAMLparam3(a_poll_mask, a_fd, a_sqe);
    struct io_uring_sqe *sqe = hemlock__basis__os__c__liburing__io_uring__sqe__of_value(a_sqe);
    io_uring_prep_poll_add(sqe, Int64_val(a_fd), Int64_val(a_poll_mask));
    CAMLreturn(Val_unit);
}

/* val prep_cancel: flags -> user_data -> t -> unit */
CAMLprim value
hemlock__basis__os__c__liburing__io_uring__sqe__prep_cancel64(value a_flags, value a_user_data, value a_sqe) {
    CAMLparam3(a_flags, a_user_data, a_sqe);
    struct io_uring_sqe *sqe = hemlock__basis__os__c__liburing__io_uring__sqe__of_value(a_sqe);
    io_uring_prep_cancel64(sqe, (uint64_t)Int64_val(a_user_data), Int64_val(a_flags));
    CAMLreturn(Val_unit);
}

/* val io_uring_prep_cancel_fd: flags -> fd -> io_uring_sqe -> unit */
CAMLprim value
hemlock__basis__os__c__liburing__io_uring__sqe__prep_cancel_fd(value a_flags, value a_fd, value a_sqe) {
    CAMLparam3(a_flags, a_fd, a_sqe);
    struct io_uring_sqe *sqe = hemlock__basis__os__c__liburing__io_uring__sqe__of_value(a_sqe);
    io_uring_prep_cancel_fd(sqe, Int64_val(a_fd), (unsigned int)Int64_val(a_flags));
    CAMLreturn(Val_unit);
}

/* val prep_connect: Sockaddr.t -> fd -> t -> unit */
CAMLprim value
hemlock__basis__os__c__liburing__io_uring__sqe__prep_connect(value a_sockaddr, value a_fd, value a_sqe) {
    CAMLparam3(a_sockaddr, a_fd, a_sqe);
    struct io_uring_sqe *sqe = hemlock__basis__os__c__liburing__io_uring__sqe__of_value(a_sqe);
    struct hemlock_sockaddr *sa = hemlock__basis__os__c__sockaddr__of_value(a_sockaddr);
    io_uring_prep_connect(sqe, Int64_val(a_fd),
        (const struct sockaddr *)sa->data, sa->len);
    CAMLreturn(Val_unit);
}

/* val prep_accept: flags -> Sockaddr.t -> fd -> t -> unit
 * Pass a value from Sockaddr.sockaddr_*_alloc; the kernel fills in the peer
 * address and updates sa->len.  Keep the Sockaddr.t value alive until the
 * CQE arrives, then read the address back with Sockaddr.sockaddr_*_* getters. */
CAMLprim value
hemlock__basis__os__c__liburing__io_uring__sqe__prep_accept(
    value a_flags, value a_sockaddr, value a_fd, value a_sqe) {
    CAMLparam4(a_flags, a_sockaddr, a_fd, a_sqe);
    struct io_uring_sqe *sqe = hemlock__basis__os__c__liburing__io_uring__sqe__of_value(a_sqe);
    struct hemlock_sockaddr *sa = hemlock__basis__os__c__sockaddr__of_value(a_sockaddr);
    io_uring_prep_accept(sqe, Int64_val(a_fd),
        (struct sockaddr *)sa->data, &sa->len, Int64_val(a_flags));
    CAMLreturn(Val_unit);
}

/* val prep_recv: flags -> len -> buf -> sockfd -> t -> unit */
CAMLprim value
hemlock__basis__os__c__liburing__io_uring__sqe__prep_recv(
    value a_flags, value a_len, value a_buf, value a_sockfd, value a_sqe) {
    CAMLparam5(a_flags, a_len, a_buf, a_sockfd, a_sqe);
    struct io_uring_sqe *sqe = hemlock__basis__os__c__liburing__io_uring__sqe__of_value(a_sqe);
    io_uring_prep_recv(sqe, Int64_val(a_sockfd),
        Bytes_val(a_buf), Int64_val(a_len), Int64_val(a_flags));
    CAMLreturn(Val_unit);
}

/* val prep_send: flags -> len -> buf -> sockfd -> t -> unit */
CAMLprim value
hemlock__basis__os__c__liburing__io_uring__sqe__prep_send(
    value a_flags, value a_len, value a_buf, value a_sockfd, value a_sqe) {
    CAMLparam5(a_flags, a_len, a_buf, a_sockfd, a_sqe);
    struct io_uring_sqe *sqe = hemlock__basis__os__c__liburing__io_uring__sqe__of_value(a_sqe);
    io_uring_prep_send(sqe, Int64_val(a_sockfd),
        Bytes_val(a_buf), Int64_val(a_len), Int64_val(a_flags));
    CAMLreturn(Val_unit);
}

/* val prep_timeout: flags -> count -> tv_nsec -> tv_sec -> t -> unit */
CAMLprim value
hemlock__basis__os__c__liburing__io_uring__sqe__prep_timeout(
    value a_flags, value a_count, value a_tv_nsec, value a_tv_sec, value a_sqe) {
    CAMLparam5(a_flags, a_count, a_tv_nsec, a_tv_sec, a_sqe);
    struct io_uring_sqe *sqe = hemlock__basis__os__c__liburing__io_uring__sqe__of_value(a_sqe);
    struct __kernel_timespec ts = {
        .tv_sec  = (long long)Int64_val(a_tv_sec),
        .tv_nsec = (long long)Int64_val(a_tv_nsec)
    };
    io_uring_prep_timeout(sqe, &ts, Int64_val(a_count), Int64_val(a_flags));
    CAMLreturn(Val_unit);
}

/* val prep_link_timeout: flags -> tv_nsec -> tv_sec -> t -> unit */
CAMLprim value
hemlock__basis__os__c__liburing__io_uring__sqe__prep_link_timeout(
    value a_flags, value a_tv_nsec, value a_tv_sec, value a_sqe) {
    CAMLparam4(a_flags, a_tv_nsec, a_tv_sec, a_sqe);
    struct io_uring_sqe *sqe = hemlock__basis__os__c__liburing__io_uring__sqe__of_value(a_sqe);
    struct __kernel_timespec ts = {
        .tv_sec  = (long long)Int64_val(a_tv_sec),
        .tv_nsec = (long long)Int64_val(a_tv_nsec)
    };
    io_uring_prep_link_timeout(sqe, &ts, Int64_val(a_flags));
    CAMLreturn(Val_unit);
}

/* val prep_splice:
 *   splice_flags -> nbytes -> off_out -> fd_out -> off_in -> fd_in -> t -> unit
 *
 * 7 arguments requires bytecode + native split. */
CAMLprim value
hemlock__basis__os__c__liburing__io_uring__sqe__prep_splice_native(
    value a_splice_flags, value a_nbytes,
    value a_off_out, value a_fd_out,
    value a_off_in, value a_fd_in,
    value a_sqe) {
    CAMLparam5(a_splice_flags, a_nbytes, a_off_out, a_fd_out, a_off_in);
    CAMLxparam2(a_fd_in, a_sqe);
    struct io_uring_sqe *sqe = hemlock__basis__os__c__liburing__io_uring__sqe__of_value(a_sqe);
    io_uring_prep_splice(sqe,
        Int64_val(a_fd_in),  Int64_val(a_off_in),
        Int64_val(a_fd_out), Int64_val(a_off_out),
        Int64_val(a_nbytes), Int64_val(a_splice_flags));
    CAMLreturn(Val_unit);
}

CAMLprim value
hemlock__basis__os__c__liburing__io_uring__sqe__prep_splice(value *argv, int argn) {
    (void)argn;
    return hemlock__basis__os__c__liburing__io_uring__sqe__prep_splice_native(
        argv[0], argv[1], argv[2], argv[3], argv[4], argv[5], argv[6]);
}

/* val prep_renameat:
 *   flags -> newpath -> newdirfd -> oldpath -> olddirfd -> t -> unit */
CAMLprim value
hemlock__basis__os__c__liburing__io_uring__sqe__prep_renameat_native(
    value a_flags, value a_newpath, value a_newdirfd,
    value a_oldpath, value a_olddirfd, value a_sqe) {
    CAMLparam5(a_flags, a_newpath, a_newdirfd, a_oldpath, a_olddirfd);
    CAMLxparam1(a_sqe);
    struct io_uring_sqe *sqe = hemlock__basis__os__c__liburing__io_uring__sqe__of_value(a_sqe);
    io_uring_prep_renameat(sqe,
        Int64_val(a_olddirfd), String_val(a_oldpath),
        Int64_val(a_newdirfd), String_val(a_newpath),
        Int64_val(a_flags));
    CAMLreturn(Val_unit);
}

CAMLprim value
hemlock__basis__os__c__liburing__io_uring__sqe__prep_renameat(value *argv, int argn) {
    (void)argn;
    return hemlock__basis__os__c__liburing__io_uring__sqe__prep_renameat_native(
        argv[0], argv[1], argv[2], argv[3], argv[4], argv[5]);
}

/* val prep_unlinkat: flags -> path -> dfd -> t -> unit */
CAMLprim value
hemlock__basis__os__c__liburing__io_uring__sqe__prep_unlinkat(
    value a_flags, value a_path, value a_dfd, value a_sqe) {
    CAMLparam4(a_flags, a_path, a_dfd, a_sqe);
    struct io_uring_sqe *sqe = hemlock__basis__os__c__liburing__io_uring__sqe__of_value(a_sqe);
    io_uring_prep_unlinkat(sqe, Int64_val(a_dfd), String_val(a_path), Int64_val(a_flags));
    CAMLreturn(Val_unit);
}

/* val prep_mkdirat: mode -> path -> dfd -> t -> unit */
CAMLprim value
hemlock__basis__os__c__liburing__io_uring__sqe__prep_mkdirat(
    value a_mode, value a_path, value a_dfd, value a_sqe) {
    CAMLparam4(a_mode, a_path, a_dfd, a_sqe);
    struct io_uring_sqe *sqe = hemlock__basis__os__c__liburing__io_uring__sqe__of_value(a_sqe);
    io_uring_prep_mkdirat(sqe, Int64_val(a_dfd), String_val(a_path), Int64_val(a_mode));
    CAMLreturn(Val_unit);
}

/* val queue_exit: t -> unit */
CAMLprim value
hemlock__basis__os__c__liburing__io_uring__queue_exit(value a_ring) {
    CAMLparam1(a_ring);
    struct io_uring *ring = hemlock__basis__os__c__liburing__io_uring__of_value(a_ring);
    if (ring != NULL) {
        io_uring_queue_exit(ring);
        free(ring);
        *((struct io_uring **)Data_custom_val(a_ring)) = NULL;
    }
    CAMLreturn(Val_unit);
}
