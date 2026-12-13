module Iosqe : sig
  (*****************************************************************************
   * SQE flags (IOSQE_*
   *****************************************************************************)

  type t = U32.t

  include Flags_intf.S with type t := t

  val fixed_file       : t (* IOSQE_FIXED_FILE *)
  val io_drain         : t (* IOSQE_IO_DRAIN *)
  val io_link          : t (* IOSQE_IO_LINK *)
  val io_hardlink      : t (* IOSQE_IO_HARDLINK *)
  val async            : t (* IOSQE_ASYNC *)
  val buffer_select    : t (* IOSQE_BUFFER_SELECT *)
  val cqe_skip_success : t (* IOSQE_CQE_SKIP_SUCCESS *)
end

module Ioring : sig
  module Setup : sig
    (*****************************************************************************
     * Setup flags (IORING_SETUP_*
     *****************************************************************************)

    type t = U32.t

    include Flags_intf.S with type t := t

    val iopoll             : t (* IORING_SETUP_IOPOLL *)
    val sqpoll             : t (* IORING_SETUP_SQPOLL *)
    val sq_aff             : t (* IORING_SETUP_SQ_AFF *)
    val cqsize             : t (* IORING_SETUP_CQSIZE *)
    val clamp              : t (* IORING_SETUP_CLAMP *)
    val attach_wq          : t (* IORING_SETUP_ATTACH_WQ *)
    val r_disabled         : t (* IORING_SETUP_R_DISABLED *)
    val submit_all         : t (* IORING_SETUP_SUBMIT_ALL *)
    val coop_taskrun       : t (* IORING_SETUP_COOP_TASKRUN *)
    val taskrun_flag       : t (* IORING_SETUP_TASKRUN_FLAG *)
    val sqe128             : t (* IORING_SETUP_SQE128 *)
    val cqe32              : t (* IORING_SETUP_CQE32 *)
    val single_issuer      : t (* IORING_SETUP_SINGLE_ISSUER *)
    val defer_taskrun      : t (* IORING_SETUP_DEFER_TASKRUN *)
    val no_mmap            : t (* IORING_SETUP_NO_MMAP *)
    val registered_fd_only : t (* IORING_SETUP_REGISTERED_FD_ONLY *)
    val no_sqarray         : t (* IORING_SETUP_NO_SQARRAY *)
    val hybrid_iopoll      : t (* IORING_SETUP_HYBRID_IOPOLL *)
    val cqe_mixed          : t (* IORING_SETUP_CQE_MIXED *)
    val sqe_mixed          : t (* IORING_SETUP_SQE_MIXED *)
    val sq_rewind          : t (* IORING_SETUP_SQ_REWIND *)
  end

  module Feat : sig
    (*****************************************************************************
     * Feature flags (IORING_FEAT_*
     *****************************************************************************)

    type t = U32.t

    include Flags_intf.S with type t := t

    val single_mmap     : t (* IORING_FEAT_SINGLE_MMAP *)
    val nodrop          : t (* IORING_FEAT_NODROP *)
    val submit_stable   : t (* IORING_FEAT_SUBMIT_STABLE *)
    val rw_cur_pos      : t (* IORING_FEAT_RW_CUR_POS *)
    val cur_personality : t (* IORING_FEAT_CUR_PERSONALITY *)
    val fast_poll       : t (* IORING_FEAT_FAST_POLL *)
    val poll_32bits     : t (* IORING_FEAT_POLL_32BITS *)
    val sqpoll_nonfixed : t (* IORING_FEAT_SQPOLL_NONFIXED *)
    val ext_arg         : t (* IORING_FEAT_EXT_ARG *)
    val native_workers  : t (* IORING_FEAT_NATIVE_WORKERS *)
    val rsrc_tags       : t (* IORING_FEAT_RSRC_TAGS *)
    val cqe_skip        : t (* IORING_FEAT_CQE_SKIP *)
    val linked_file     : t (* IORING_FEAT_LINKED_FILE *)
    val reg_reg_ring    : t (* IORING_FEAT_REG_REG_RING *)
    val recvsend_bundle : t (* IORING_FEAT_RECVSEND_BUNDLE *)
    val min_timeout     : t (* IORING_FEAT_MIN_TIMEOUT *)
    val rw_attr         : t (* IORING_FEAT_RW_ATTR *)
    val no_iowait       : t (* IORING_FEAT_NO_IOWAIT *)
  end

  module Cqe_f : sig
    (*****************************************************************************
     * CQE flags (IORING_CQE_F_*
     *****************************************************************************)

    type t = U32.t

    include Flags_intf.S with type t := t

    val buffer    : t (* IORING_CQE_F_BUFFER *)
    val more      : t (* IORING_CQE_F_MORE *)
    val sock_nonempty : t (* IORING_CQE_F_SOCK_NONEMPTY *)
    val notif     : t (* IORING_CQE_F_NOTIF *)
    val buf_more  : t (* IORING_CQE_F_BUF_MORE *)
    val skip      : t (* IORING_CQE_F_SKIP *)
    val cqe32     : t (* IORING_CQE_F_32 *)
    val tstamp_hw : t (* IORING_CQE_F_TSTAMP_HW *)
  end

  module Op : sig
    (*****************************************************************************
     * Opcodes (IORING_OP_*
     *****************************************************************************)

    type t = U32.t

    include Flags_intf.S with type t := t

    val nop              : t (* IORING_OP_NOP *)
    val readv            : t (* IORING_OP_READV *)
    val writev           : t (* IORING_OP_WRITEV *)
    val fsync            : t (* IORING_OP_FSYNC *)
    val read_fixed       : t (* IORING_OP_READ_FIXED *)
    val write_fixed      : t (* IORING_OP_WRITE_FIXED *)
    val poll_add         : t (* IORING_OP_POLL_ADD *)
    val poll_remove      : t (* IORING_OP_POLL_REMOVE *)
    val sync_file_range  : t (* IORING_OP_SYNC_FILE_RANGE *)
    val sendmsg          : t (* IORING_OP_SENDMSG *)
    val recvmsg          : t (* IORING_OP_RECVMSG *)
    val timeout          : t (* IORING_OP_TIMEOUT *)
    val timeout_remove   : t (* IORING_OP_TIMEOUT_REMOVE *)
    val accept           : t (* IORING_OP_ACCEPT *)
    val async_cancel     : t (* IORING_OP_ASYNC_CANCEL *)
    val link_timeout     : t (* IORING_OP_LINK_TIMEOUT *)
    val connect          : t (* IORING_OP_CONNECT *)
    val fallocate        : t (* IORING_OP_FALLOCATE *)
    val openat           : t (* IORING_OP_OPENAT *)
    val close            : t (* IORING_OP_CLOSE *)
    val files_update     : t (* IORING_OP_FILES_UPDATE *)
    val statx            : t (* IORING_OP_STATX *)
    val read             : t (* IORING_OP_READ *)
    val write            : t (* IORING_OP_WRITE *)
    val fadvise          : t (* IORING_OP_FADVISE *)
    val madvise          : t (* IORING_OP_MADVISE *)
    val send             : t (* IORING_OP_SEND *)
    val recv             : t (* IORING_OP_RECV *)
    val openat2          : t (* IORING_OP_OPENAT2 *)
    val epoll_ctl        : t (* IORING_OP_EPOLL_CTL *)
    val splice           : t (* IORING_OP_SPLICE *)
    val provide_buffers  : t (* IORING_OP_PROVIDE_BUFFERS *)
    val remove_buffers   : t (* IORING_OP_REMOVE_BUFFERS *)
    val tee              : t (* IORING_OP_TEE *)
    val shutdown         : t (* IORING_OP_SHUTDOWN *)
    val renameat         : t (* IORING_OP_RENAMEAT *)
    val unlinkat         : t (* IORING_OP_UNLINKAT *)
    val mkdirat          : t (* IORING_OP_MKDIRAT *)
    val symlinkat        : t (* IORING_OP_SYMLINKAT *)
    val linkat           : t (* IORING_OP_LINKAT *)
    val msg_ring         : t (* IORING_OP_MSG_RING *)
    val fsetxattr        : t (* IORING_OP_FSETXATTR *)
    val setxattr         : t (* IORING_OP_SETXATTR *)
    val fgetxattr        : t (* IORING_OP_FGETXATTR *)
    val getxattr         : t (* IORING_OP_GETXATTR *)
    val socket           : t (* IORING_OP_SOCKET *)
    val uring_cmd        : t (* IORING_OP_URING_CMD *)
    val send_zc          : t (* IORING_OP_SEND_ZC *)
    val sendmsg_zc       : t (* IORING_OP_SENDMSG_ZC *)
    val read_multishot   : t (* IORING_OP_READ_MULTISHOT *)
    val waitid           : t (* IORING_OP_WAITID *)
    val futex_wait       : t (* IORING_OP_FUTEX_WAIT *)
    val futex_wake       : t (* IORING_OP_FUTEX_WAKE *)
    val futex_waitv      : t (* IORING_OP_FUTEX_WAITV *)
    val fixed_fd_install : t (* IORING_OP_FIXED_FD_INSTALL *)
    val ftruncate        : t (* IORING_OP_FTRUNCATE *)
    val bind             : t (* IORING_OP_BIND *)
    val listen           : t (* IORING_OP_LISTEN *)
    val recv_zc          : t (* IORING_OP_RECV_ZC *)
    val epoll_wait       : t (* IORING_OP_EPOLL_WAIT *)
    val readv_fixed      : t (* IORING_OP_READV_FIXED *)
    val writev_fixed     : t (* IORING_OP_WRITEV_FIXED *)
    val pipe             : t (* IORING_OP_PIPE *)
    val nop128           : t (* IORING_OP_NOP128 *)
    val uring_cmd128     : t (* IORING_OP_URING_CMD128 *)
    val last             : t (* IORING_OP_LAST *)
  end

  module Fsync : sig
    (*****************************************************************************
     * Fsync flags (IORING_FSYNC_*
     *****************************************************************************)

    type t = U32.t

    include Flags_intf.S with type t := t

    val datasync : t (* IORING_FSYNC_DATASYNC *)
  end

  module Timeout : sig
    (*****************************************************************************
     * Timeout flags (IORING_TIMEOUT_*
     *****************************************************************************)

    type t = U32.t

    include Flags_intf.S with type t := t

    val abs           : t (* IORING_TIMEOUT_ABS *)
    val update        : t (* IORING_TIMEOUT_UPDATE *)
    val boottime      : t (* IORING_TIMEOUT_BOOTTIME *)
    val realtime      : t (* IORING_TIMEOUT_REALTIME *)
    val link_update   : t (* IORING_LINK_TIMEOUT_UPDATE *)
    val etime_success : t (* IORING_TIMEOUT_ETIME_SUCCESS *)
    val multishot     : t (* IORING_TIMEOUT_MULTISHOT *)
    val clock_mask    : t (* IORING_TIMEOUT_CLOCK_MASK *)
    val update_mask   : t (* IORING_TIMEOUT_UPDATE_MASK *)
  end

  module Async_cancel : sig
    (*****************************************************************************
     * Async cancel flags (IORING_ASYNC_CANCEL_*
     *****************************************************************************)

    type t = U32.t

    include Flags_intf.S with type t := t

    val all      : t (* IORING_ASYNC_CANCEL_ALL *)
    val fd       : t (* IORING_ASYNC_CANCEL_FD *)
    val any      : t (* IORING_ASYNC_CANCEL_ANY *)
    val fd_fixed : t (* IORING_ASYNC_CANCEL_FD_FIXED *)
    val userdata : t (* IORING_ASYNC_CANCEL_USERDATA *)
    val op       : t (* IORING_ASYNC_CANCEL_OP *)
  end

  module Recvsend : sig
    (*****************************************************************************
     * Recv/send flags (IORING_RECVSEND_*
     *****************************************************************************)

    type t = U32.t

    include Flags_intf.S with type t := t

    val poll_first : t (* IORING_RECVSEND_POLL_FIRST *)
    val fixed_buf  : t (* IORING_RECVSEND_FIXED_BUF *)
    val bundle     : t (* IORING_RECVSEND_BUNDLE *)
  end

  module Poll : sig
    (*****************************************************************************
     * Poll flags (IORING_POLL_ADD_*
     *****************************************************************************)

    type t = U32.t

    include Flags_intf.S with type t := t

    val add_multi        : t (* IORING_POLL_ADD_MULTI *)
    val update_events    : t (* IORING_POLL_UPDATE_EVENTS *)
    val update_user_data : t (* IORING_POLL_UPDATE_USER_DATA *)
    val add_level        : t (* IORING_POLL_ADD_LEVEL *)
  end

  module Msg : sig
    (*****************************************************************************
     * Msg ring op types (IORING_MSG_*
     *****************************************************************************)

    type t = U32.t

    include Flags_intf.S with type t := t

    val data    : t (* IORING_MSG_DATA *)
    val send_fd : t (* IORING_MSG_SEND_FD *)
  end

  module Msg_ring : sig
    (*****************************************************************************
     * MSG_RING flags (IORING_MSG_RING_*
     *****************************************************************************)

    type t = U32.t

    include Flags_intf.S with type t := t

    val cqe_skip   : t (* IORING_MSG_RING_CQE_SKIP *)
    val flags_pass : t (* IORING_MSG_RING_FLAGS_PASS *)
  end

  module Send_zc : sig
    (*****************************************************************************
     * Send ZC flags (IORING_SEND_ZC_*
     *****************************************************************************)

    type t = U32.t

    include Flags_intf.S with type t := t

    val report_usage : t (* IORING_SEND_ZC_REPORT_USAGE *)
  end

  module Enter : sig
    (*****************************************************************************
     * Enter flags (IORING_ENTER_*
     *****************************************************************************)

    type t = U32.t

    include Flags_intf.S with type t := t

    val getevents       : t (* IORING_ENTER_GETEVENTS *)
    val sq_wakeup       : t (* IORING_ENTER_SQ_WAKEUP *)
    val sq_wait         : t (* IORING_ENTER_SQ_WAIT *)
    val ext_arg         : t (* IORING_ENTER_EXT_ARG *)
    val registered_ring : t (* IORING_ENTER_REGISTERED_RING *)
    val abs_timer       : t (* IORING_ENTER_ABS_TIMER *)
    val ext_arg_reg     : t (* IORING_ENTER_EXT_ARG_REG *)
    val no_iowait       : t (* IORING_ENTER_NO_IOWAIT *)
  end

  module Register : sig
    (*****************************************************************************
     * Register opcodes (IORING_REGISTER_*
     *****************************************************************************)

    type t = U32.t

    include Flags_intf.S with type t := t

    val buffers          : t (* IORING_REGISTER_BUFFERS *)
    val files            : t (* IORING_REGISTER_FILES *)
    val eventfd          : t (* IORING_REGISTER_EVENTFD *)
    val files_update     : t (* IORING_REGISTER_FILES_UPDATE *)
    val eventfd_async    : t (* IORING_REGISTER_EVENTFD_ASYNC *)
    val probe            : t (* IORING_REGISTER_PROBE *)
    val personality      : t (* IORING_REGISTER_PERSONALITY *)
    val restrictions     : t (* IORING_REGISTER_RESTRICTIONS *)
    val enable_rings     : t (* IORING_REGISTER_ENABLE_RINGS *)
    val files2           : t (* IORING_REGISTER_FILES2 *)
    val files_update2    : t (* IORING_REGISTER_FILES_UPDATE2 *)
    val buffers2         : t (* IORING_REGISTER_BUFFERS2 *)
    val buffers_update   : t (* IORING_REGISTER_BUFFERS_UPDATE *)
    val iowq_aff         : t (* IORING_REGISTER_IOWQ_AFF *)
    val iowq_max_workers : t (* IORING_REGISTER_IOWQ_MAX_WORKERS *)
    val ring_fds         : t (* IORING_REGISTER_RING_FDS *)
    val pbuf_ring        : t (* IORING_REGISTER_PBUF_RING *)
    val sync_cancel      : t (* IORING_REGISTER_SYNC_CANCEL *)
    val file_alloc_range : t (* IORING_REGISTER_FILE_ALLOC_RANGE *)
    val pbuf_status    : t (* IORING_REGISTER_PBUF_STATUS *)
    val napi           : t (* IORING_REGISTER_NAPI *)
    val clock          : t (* IORING_REGISTER_CLOCK *)
    val clone_buffers  : t (* IORING_REGISTER_CLONE_BUFFERS *)
    val send_msg_ring        : t (* IORING_REGISTER_SEND_MSG_RING *)
    val zcrx_ifq             : t (* IORING_REGISTER_ZCRX_IFQ *)
    val resize_rings         : t (* IORING_REGISTER_RESIZE_RINGS *)
    val mem_region           : t (* IORING_REGISTER_MEM_REGION *)
    val query                : t (* IORING_REGISTER_QUERY *)
    val last                 : t (* IORING_REGISTER_LAST *)
    val use_registered_ring  : t (* IORING_REGISTER_USE_REGISTERED_RING *)
  end

  module Unregister : sig
    (*****************************************************************************
     * Unregister opcodes (IORING_UNREGISTER_*
     *****************************************************************************)

    type t = Register.t

    include Flags_intf.S with type t := t

    val buffers     : t (* IORING_UNREGISTER_BUFFERS *)
    val files       : t (* IORING_UNREGISTER_FILES *)
    val eventfd     : t (* IORING_UNREGISTER_EVENTFD *)
    val personality : t (* IORING_UNREGISTER_PERSONALITY *)
    val iowq_aff    : t (* IORING_UNREGISTER_IOWQ_AFF *)
    val ring_fds    : t (* IORING_UNREGISTER_RING_FDS *)
    val pbuf_ring   : t (* IORING_UNREGISTER_PBUF_RING *)
    val napi        : t (* IORING_UNREGISTER_NAPI *)
  end

  module Restriction : sig
    (*****************************************************************************
     * Restriction opcodes (IORING_RESTRICTION_*
     *****************************************************************************)

    type t = U32.t

    include Flags_intf.S with type t := t

    val register_op        : t (* IORING_RESTRICTION_REGISTER_OP *)
    val sqe_op             : t (* IORING_RESTRICTION_SQE_OP *)
    val sqe_flags_allowed  : t (* IORING_RESTRICTION_SQE_FLAGS_ALLOWED *)
    val sqe_flags_required : t (* IORING_RESTRICTION_SQE_FLAGS_REQUIRED *)
    val last               : t (* IORING_RESTRICTION_LAST *)
  end
end

(*****************************************************************************
 * Type aliases
 *****************************************************************************)

type entries      = U32.t
type res          = I32.t
type wait_nr      = U32.t
type fd           = I32.t
type buf          = bytes
type nbytes       = U32.t
type offset       = U64.t
type dfd          = Fcntl.At.dfd
type path         = string
type mode         = Stat.Mode.t
type poll_mask    = Poll.Event.t
type user_data    = U64.t
type sockfd       = I32.t
type len          = U32.t
type count        = U32.t
type tv_sec       = I64.t
type tv_nsec      = I64.t
type fd_in        = I32.t
type off_in       = I64.t
type fd_out       = I32.t
type off_out      = I64.t
type splice_flags = Fcntl.Splice.F.t
type olddirfd     = Fcntl.At.dfd
type oldpath      = string
type newdirfd     = Fcntl.At.dfd
type newpath      = string
type nr_args      = U32.t

module Io_uring : sig
  type t

  module Sqe : sig
    type t

    val set_data64 : user_data -> t -> unit (* io_uring_sqe_set_data64 *)
    val prep_nop    : t -> unit (* io_uring_prep_nop *)
    val prep_read   : offset -> nbytes -> buf -> fd -> t -> unit (* io_uring_prep_read *)
    val prep_write  : offset -> nbytes -> buf -> fd -> t -> unit (* io_uring_prep_write *)
    val prep_openat : mode -> Fcntl.O.t -> path -> dfd -> t -> unit (* io_uring_prep_openat *)
    val prep_close  : fd -> t -> unit (* io_uring_prep_close *)
    val prep_fsync    : Ioring.Fsync.t -> fd -> t -> unit (* io_uring_prep_fsync *)
    val prep_poll_add : poll_mask -> fd -> t -> unit (* io_uring_prep_poll_add *)
    val prep_cancel64  : Ioring.Async_cancel.t -> user_data -> t -> unit (* io_uring_prep_cancel64 *)
    val prep_cancel_fd : Ioring.Async_cancel.t -> fd -> t -> unit (* io_uring_prep_cancel_fd *)
    val prep_connect : Sockaddr.sockaddr -> fd -> t -> unit (* io_uring_prep_connect *)
    val prep_accept  : Socket.Sock.t -> Sockaddr.sockaddr -> fd -> t -> unit (* io_uring_prep_accept *)
    val prep_recv     : Socket.Msg.t -> len -> buf -> sockfd -> t -> unit (* io_uring_prep_recv *)
    val prep_send     : Socket.Msg.t -> len -> buf -> sockfd -> t -> unit (* io_uring_prep_send *)
    val prep_timeout      : Ioring.Timeout.t -> count -> tv_nsec -> tv_sec -> t -> unit (* io_uring_prep_timeout *)
    val prep_link_timeout : Ioring.Timeout.t -> tv_nsec -> tv_sec -> t -> unit (* io_uring_prep_link_timeout *)
    val prep_splice : (* io_uring_prep_splice *)
      splice_flags -> nbytes -> off_out -> fd_out -> off_in -> fd_in -> t -> unit
    val prep_renameat : (* io_uring_prep_renameat *)
      Fcntl.At.t -> newpath -> newdirfd -> oldpath -> olddirfd -> t -> unit
    val prep_unlinkat : Fcntl.At.t -> path -> dfd -> t -> unit (* io_uring_prep_unlinkat *)
    val prep_mkdirat  : mode -> path -> dfd -> t -> unit (* io_uring_prep_mkdirat *)
  end

  module Cqe : sig
    type t

    val res        : t -> (res, Errno.t) result (* io_uring_cqe.res *)
    val flags      : t -> Ioring.Cqe_f.t (* io_uring_cqe.flags *)
    val get_data64 : t -> user_data (* io_uring_cqe_get_data64 *)
  end

  module Restriction : sig
    (*****************************************************************************
     * Restriction (struct io_uring_restriction)
     *****************************************************************************)

    type t

    val make_register_op        : Ioring.Register.t -> t (* IORING_RESTRICTION_REGISTER_OP *)
    val make_sqe_op             : Ioring.Op.t -> t (* IORING_RESTRICTION_SQE_OP *)
    val make_sqe_flags_allowed  : Iosqe.t -> t (* IORING_RESTRICTION_SQE_FLAGS_ALLOWED *)
    val make_sqe_flags_required : Iosqe.t -> t (* IORING_RESTRICTION_SQE_FLAGS_REQUIRED *)
    val to_bytes                : t list -> buf * nr_args
  end

  module Attr_pi : sig
    (*****************************************************************************
     * Attr_pi (struct io_uring_attr_pi)
     *****************************************************************************)

    type t

    val make : unit -> t (* struct io_uring_attr_pi *)

    val set_flags   : U32.t -> t -> unit (* io_uring_attr_pi.flags *)
    val set_app_tag : U32.t -> t -> unit (* io_uring_attr_pi.app_tag *)
    val set_len     : U32.t -> t -> unit (* io_uring_attr_pi.len *)
    val set_addr    : U64.t -> t -> unit (* io_uring_attr_pi.addr *)
    val set_seed    : U64.t -> t -> unit (* io_uring_attr_pi.seed *)
  end

  module Files_update : sig
    (*****************************************************************************
     * Files_update (struct io_uring_files_update)
     *****************************************************************************)

    type t

    val make : unit -> t (* struct io_uring_files_update *)

    val set_offset : U32.t -> t -> unit (* io_uring_files_update.offset *)
    val set_fds    : U64.t -> t -> unit (* io_uring_files_update.fds *)
  end

  module Rsrc_register : sig
    (*****************************************************************************
     * Rsrc_register (struct io_uring_rsrc_register)
     *****************************************************************************)

    type t

    val make : unit -> t (* struct io_uring_rsrc_register *)

    val set_nr    : U32.t -> t -> unit (* io_uring_rsrc_register.nr *)
    val set_flags : U32.t -> t -> unit (* io_uring_rsrc_register.flags *)
    val set_data  : U64.t -> t -> unit (* io_uring_rsrc_register.data *)
    val set_tags  : U64.t -> t -> unit (* io_uring_rsrc_register.tags *)
  end

  module Rsrc_update : sig
    (*****************************************************************************
     * Rsrc_update (struct io_uring_rsrc_update)
     *****************************************************************************)

    type t

    val make : unit -> t (* struct io_uring_rsrc_update *)

    val set_offset : U32.t -> t -> unit (* io_uring_rsrc_update.offset *)
    val set_data   : U64.t -> t -> unit (* io_uring_rsrc_update.data *)
  end

  module Rsrc_update2 : sig
    (*****************************************************************************
     * Rsrc_update2 (struct io_uring_rsrc_update2)
     *****************************************************************************)

    type t

    val make : unit -> t (* struct io_uring_rsrc_update2 *)

    val set_offset : U32.t -> t -> unit (* io_uring_rsrc_update2.offset *)
    val set_data   : U64.t -> t -> unit (* io_uring_rsrc_update2.data *)
    val set_tags   : U64.t -> t -> unit (* io_uring_rsrc_update2.tags *)
    val set_nr     : U32.t -> t -> unit (* io_uring_rsrc_update2.nr *)
  end

  module Probe : sig
    (*****************************************************************************
     * Probe (struct io_uring_probe)
     *****************************************************************************)

    type ring = t
    type t

    val get_probe_ring : ring -> (t, Errno.t) result (* io_uring_get_probe_ring *)
    val get_probe      : unit -> (t, Errno.t) result (* io_uring_get_probe *)

    val get_last_op  : t -> Ioring.Op.t (* io_uring_probe.last_op *)
    val get_ops_len  : t -> U32.t       (* io_uring_probe.ops_len *)

    val op_supported : Ioring.Op.t -> t -> bool (* io_uring_opcode_supported *)
  end

  module Buf_reg : sig
    (*****************************************************************************
     * Buf_reg (struct io_uring_buf_reg)
     *****************************************************************************)

    type t

    val make : unit -> t (* struct io_uring_buf_reg *)

    val set_ring_addr    : U64.t -> t -> unit (* io_uring_buf_reg.ring_addr *)
    val set_ring_entries : U32.t -> t -> unit (* io_uring_buf_reg.ring_entries *)
    val set_bgid         : U32.t -> t -> unit (* io_uring_buf_reg.bgid *)
    val set_flags        : U32.t -> t -> unit (* io_uring_buf_reg.flags *)
  end

  module Buf_status : sig
    (*****************************************************************************
     * Buf_status (struct io_uring_buf_status)
     *****************************************************************************)

    type t

    val make : unit -> t (* struct io_uring_buf_status *)

    val set_buf_group : U32.t -> t -> unit (* io_uring_buf_status.buf_group *)

    val get_head : t -> U32.t (* io_uring_buf_status.head *)
  end

  module Buf_ring : sig
    (*****************************************************************************
     * Buf_ring (struct io_uring_buf_ring)
     *****************************************************************************)

    type ring = t
    type t

    val setup   : U32.t -> U32.t -> U32.t -> ring -> (t, Errno.t) result (* io_uring_setup_buf_ring *)
    val free    : U32.t -> U32.t -> t -> ring -> (res, Errno.t) result    (* io_uring_free_buf_ring *)
    val add     : U32.t -> U32.t -> buf -> U32.t -> U32.t -> t -> unit    (* io_uring_buf_ring_add *)
    val advance : U32.t -> t -> unit                                       (* io_uring_buf_ring_advance *)
  end

  module Napi : sig
    (*****************************************************************************
     * Napi (struct io_uring_napi)
     *****************************************************************************)

    type t

    val make : unit -> t (* struct io_uring_napi *)

    val set_busy_poll_to     : U32.t -> t -> unit (* io_uring_napi.busy_poll_to *)
    val set_prefer_busy_poll : bool -> t -> unit  (* io_uring_napi.prefer_busy_poll *)

    val get_busy_poll_to     : t -> U32.t (* io_uring_napi.busy_poll_to *)
    val get_prefer_busy_poll : t -> bool  (* io_uring_napi.prefer_busy_poll *)
  end

  module Clock_register : sig
    (*****************************************************************************
     * Clock_register (struct io_uring_clock_register)
     *****************************************************************************)

    type t

    val make : unit -> t (* struct io_uring_clock_register *)

    val set_clockid : U32.t -> t -> unit (* io_uring_clock_register.clockid *)
  end

  module Clone_buffers : sig
    (*****************************************************************************
     * Clone_buffers (struct io_uring_clone_buffers)
     *****************************************************************************)

    type t

    val make : unit -> t (* struct io_uring_clone_buffers *)

    val set_src_fd  : fd -> t -> unit    (* io_uring_clone_buffers.src_fd *)
    val set_flags   : U32.t -> t -> unit (* io_uring_clone_buffers.flags *)
    val set_src_off : U32.t -> t -> unit (* io_uring_clone_buffers.src_off *)
    val set_dst_off : U32.t -> t -> unit (* io_uring_clone_buffers.dst_off *)
    val set_nr      : U32.t -> t -> unit (* io_uring_clone_buffers.nr *)
  end

  module Sync_cancel_reg : sig
    (*****************************************************************************
     * Sync_cancel_reg (struct io_uring_sync_cancel_reg)
     *****************************************************************************)

    type t

    val make : unit -> t (* struct io_uring_sync_cancel_reg *)

    val set_addr             : U64.t -> t -> unit (* io_uring_sync_cancel_reg.addr *)
    val set_fd               : fd -> t -> unit    (* io_uring_sync_cancel_reg.fd *)
    val set_flags            : U32.t -> t -> unit (* io_uring_sync_cancel_reg.flags *)
    val set_timeout_tv_sec   : I64.t -> t -> unit (* io_uring_sync_cancel_reg.timeout.tv_sec *)
    val set_timeout_tv_nsec  : I64.t -> t -> unit (* io_uring_sync_cancel_reg.timeout.tv_nsec *)
    val set_opcode           : U32.t -> t -> unit (* io_uring_sync_cancel_reg.opcode *)
  end

  module File_index_range : sig
    (*****************************************************************************
     * File_index_range (struct io_uring_file_index_range)
     *****************************************************************************)

    type t

    val make : unit -> t (* struct io_uring_file_index_range *)

    val set_off : U32.t -> t -> unit (* io_uring_file_index_range.off *)
    val set_len : U32.t -> t -> unit (* io_uring_file_index_range.len *)
  end

  module Region_desc : sig
    (*****************************************************************************
     * Region_desc (struct io_uring_region_desc)
     *****************************************************************************)

    type t

    val make : unit -> t (* struct io_uring_region_desc *)

    val set_user_addr : U64.t -> t -> unit (* io_uring_region_desc.user_addr *)
    val set_size      : U64.t -> t -> unit (* io_uring_region_desc.size *)
    val set_flags     : U32.t -> t -> unit (* io_uring_region_desc.flags *)

    val get_id          : t -> U32.t (* io_uring_region_desc.id *)
    val get_mmap_offset : t -> U64.t (* io_uring_region_desc.mmap_offset *)

    val addr : t -> U64.t (* C address of the struct itself *)
  end

  module Mem_region_reg : sig
    (*****************************************************************************
     * Mem_region_reg (struct io_uring_mem_region_reg)
     *****************************************************************************)

    type t

    val make : unit -> t (* struct io_uring_mem_region_reg *)

    val set_region_uptr : U64.t -> t -> unit (* io_uring_mem_region_reg.region_uptr *)
    val set_flags       : U64.t -> t -> unit (* io_uring_mem_region_reg.flags *)
  end

  module Zcrx_area_reg : sig
    (*****************************************************************************
     * Zcrx_area_reg (struct io_uring_zcrx_area_reg)
     *****************************************************************************)

    type t

    val make : unit -> t (* struct io_uring_zcrx_area_reg *)

    val set_addr     : U64.t -> t -> unit (* io_uring_zcrx_area_reg.addr *)
    val set_len      : U64.t -> t -> unit (* io_uring_zcrx_area_reg.len *)
    val set_flags    : U32.t -> t -> unit (* io_uring_zcrx_area_reg.flags *)
    val set_dmabuf_fd : U32.t -> t -> unit (* io_uring_zcrx_area_reg.dmabuf_fd *)

    val get_rq_area_token : t -> U64.t (* io_uring_zcrx_area_reg.rq_area_token *)

    val addr_of : t -> U64.t (* C address of the struct itself *)
  end

  module Zcrx_ifq_reg : sig
    (*****************************************************************************
     * Zcrx_ifq_reg (struct io_uring_zcrx_ifq_reg)
     *****************************************************************************)

    type t

    val make : unit -> t (* struct io_uring_zcrx_ifq_reg *)

    val set_if_idx     : U32.t -> t -> unit (* io_uring_zcrx_ifq_reg.if_idx *)
    val set_if_rxq     : U32.t -> t -> unit (* io_uring_zcrx_ifq_reg.if_rxq *)
    val set_rq_entries : U32.t -> t -> unit (* io_uring_zcrx_ifq_reg.rq_entries *)
    val set_flags      : U32.t -> t -> unit (* io_uring_zcrx_ifq_reg.flags *)
    val set_area_ptr   : U64.t -> t -> unit (* io_uring_zcrx_ifq_reg.area_ptr *)
    val set_region_ptr : U64.t -> t -> unit (* io_uring_zcrx_ifq_reg.region_ptr *)

    val get_zcrx_id      : t -> U32.t (* io_uring_zcrx_ifq_reg.zcrx_id *)
    val get_offsets_head : t -> U32.t (* io_uring_zcrx_ifq_reg.offsets.head *)
    val get_offsets_tail : t -> U32.t (* io_uring_zcrx_ifq_reg.offsets.tail *)
    val get_offsets_rqes : t -> U32.t (* io_uring_zcrx_ifq_reg.offsets.rqes *)
  end

  module Getevents_arg : sig
    (*****************************************************************************
     * Getevents_arg (struct io_uring_getevents_arg)
     *****************************************************************************)

    type t

    val make : unit -> t (* struct io_uring_getevents_arg *)

    val set_sigmask      : U64.t -> t -> unit (* io_uring_getevents_arg.sigmask *)
    val set_sigmask_sz   : U32.t -> t -> unit (* io_uring_getevents_arg.sigmask_sz *)
    val set_min_wait_usec : U32.t -> t -> unit (* io_uring_getevents_arg.min_wait_usec *)
    val set_ts           : U64.t -> t -> unit (* io_uring_getevents_arg.ts *)
  end

  module Reg_wait : sig
    (*****************************************************************************
     * Reg_wait (struct io_uring_reg_wait)
     *****************************************************************************)

    type t

    val make : unit -> t (* struct io_uring_reg_wait *)

    val set_ts_tv_sec    : I64.t -> t -> unit (* io_uring_reg_wait.ts.tv_sec *)
    val set_ts_tv_nsec   : I64.t -> t -> unit (* io_uring_reg_wait.ts.tv_nsec *)
    val set_min_wait_usec : U32.t -> t -> unit (* io_uring_reg_wait.min_wait_usec *)
    val set_flags        : U32.t -> t -> unit (* io_uring_reg_wait.flags *)
    val set_sigmask      : U64.t -> t -> unit (* io_uring_reg_wait.sigmask *)
    val set_sigmask_sz   : U32.t -> t -> unit (* io_uring_reg_wait.sigmask_sz *)
  end

  module Recvmsg_out : sig
    (*****************************************************************************
     * Recvmsg_out (struct io_uring_recvmsg_out)
     *****************************************************************************)

    type t

    val of_buf : buf -> t (* view into buf *)

    val get_namelen    : t -> U32.t (* io_uring_recvmsg_out.namelen *)
    val get_controllen : t -> U32.t (* io_uring_recvmsg_out.controllen *)
    val get_payloadlen : t -> U32.t (* io_uring_recvmsg_out.payloadlen *)
    val get_flags      : t -> U32.t (* io_uring_recvmsg_out.flags *)
  end

  module Zcrx_rqe : sig
    (*****************************************************************************
     * Zcrx_rqe (struct io_uring_zcrx_rqe)
     *****************************************************************************)

    type t

    val make : unit -> t (* struct io_uring_zcrx_rqe *)

    val set_off : U64.t -> t -> unit (* io_uring_zcrx_rqe.off *)
    val set_len : U32.t -> t -> unit (* io_uring_zcrx_rqe.len *)

    val get_off : t -> U64.t (* io_uring_zcrx_rqe.off *)
    val get_len : t -> U32.t (* io_uring_zcrx_rqe.len *)
  end

  module Zcrx_cqe : sig
    (*****************************************************************************
     * Zcrx_cqe (struct io_uring_zcrx_cqe)
     *****************************************************************************)

    type t

    val make : unit -> t (* struct io_uring_zcrx_cqe *)

    val set_off : U64.t -> t -> unit (* io_uring_zcrx_cqe.off *)

    val get_off : t -> U64.t (* io_uring_zcrx_cqe.off *)
  end

  module Params : sig
    (*****************************************************************************
     * Params (struct io_uring_params)
     *****************************************************************************)

    type t

    val make : unit -> t (* struct io_uring_params *)

    val set_flags          : Ioring.Setup.t -> t -> unit (* io_uring_params.flags *)
    val set_sq_thread_cpu  : U32.t -> t -> unit (* io_uring_params.sq_thread_cpu *)
    val set_sq_thread_idle : U32.t -> t -> unit (* io_uring_params.sq_thread_idle *)
    val set_wq_fd          : fd -> t -> unit (* io_uring_params.wq_fd *)

    val get_sq_entries : t -> U32.t (* io_uring_params.sq_entries *)
    val get_cq_entries : t -> U32.t (* io_uring_params.cq_entries *)
    val get_flags      : t -> Ioring.Setup.t (* io_uring_params.flags *)
    val get_features   : t -> Ioring.Feat.t (* io_uring_params.features *)

    val get_sq_off_head         : t -> U32.t (* io_uring_params.sq_off.head *)
    val get_sq_off_tail         : t -> U32.t (* io_uring_params.sq_off.tail *)
    val get_sq_off_ring_mask    : t -> U32.t (* io_uring_params.sq_off.ring_mask *)
    val get_sq_off_ring_entries : t -> U32.t (* io_uring_params.sq_off.ring_entries *)
    val get_sq_off_flags        : t -> U32.t (* io_uring_params.sq_off.flags *)
    val get_sq_off_dropped      : t -> U32.t (* io_uring_params.sq_off.dropped *)
    val get_sq_off_array        : t -> U32.t (* io_uring_params.sq_off.array *)
    val get_sq_off_user_addr    : t -> U64.t (* io_uring_params.sq_off.user_addr *)

    val get_cq_off_head         : t -> U32.t (* io_uring_params.cq_off.head *)
    val get_cq_off_tail         : t -> U32.t (* io_uring_params.cq_off.tail *)
    val get_cq_off_ring_mask    : t -> U32.t (* io_uring_params.cq_off.ring_mask *)
    val get_cq_off_ring_entries : t -> U32.t (* io_uring_params.cq_off.ring_entries *)
    val get_cq_off_overflow     : t -> U32.t (* io_uring_params.cq_off.overflow *)
    val get_cq_off_cqes         : t -> U32.t (* io_uring_params.cq_off.cqes *)
    val get_cq_off_flags        : t -> U32.t (* io_uring_params.cq_off.flags *)
    val get_cq_off_user_addr    : t -> U64.t (* io_uring_params.cq_off.user_addr *)
  end

  (*****************************************************************************
   * Syscalls
   *****************************************************************************)

  val setup    : U32.t -> Params.t -> (fd, Errno.t) result (* io_uring_setup *)
  val enter    : fd -> U32.t -> U32.t -> Ioring.Enter.t -> (res, Errno.t) result (* io_uring_enter *)
  val register : fd -> Ioring.Register.t -> buf option -> nr_args -> (res, Errno.t) result (* io_uring_register *)

  (*****************************************************************************
   * Liburing wrapper functions
   *****************************************************************************)

  val queue_init      : entries -> Ioring.Setup.t -> (t, Errno.t) result (* io_uring_queue_init *)
  val queue_exit      : t -> unit (* io_uring_queue_exit *)
  val get_sqe         : t -> Sqe.t option (* io_uring_get_sqe *)
  val submit          : t -> (entries, Errno.t) result (* io_uring_submit *)
  val submit_and_wait : wait_nr -> t -> (entries, Errno.t) result (* io_uring_submit_and_wait *)
  val wait_cqe        : t -> (Cqe.t, Errno.t) result (* io_uring_wait_cqe *)
  val peek_cqe        : t -> (Cqe.t, Errno.t) result (* io_uring_peek_cqe *)
  val cqe_seen        : Cqe.t -> t -> unit (* io_uring_cqe_seen *)
  val sq_ready        : t -> entries (* io_uring_sq_ready *)
  val cq_ready        : t -> entries (* io_uring_cq_ready *)
end
