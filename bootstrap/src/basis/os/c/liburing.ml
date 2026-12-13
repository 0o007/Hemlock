type errno = Errno.t

module Iosqe = struct
  (*****************************************************************************
   * SQE flags IOSQE_*
   *****************************************************************************)

  type t = U32.t

  include (Flags_intf.U32 : Flags_intf.S with type t := t)

  external fixed_file       : unit -> t = "hemlock__basis__os__c__liburing__iosqe__fixed_file"
  external io_drain         : unit -> t = "hemlock__basis__os__c__liburing__iosqe__io_drain"
  external io_link          : unit -> t = "hemlock__basis__os__c__liburing__iosqe__io_link"
  external io_hardlink      : unit -> t = "hemlock__basis__os__c__liburing__iosqe__io_hardlink"
  external async            : unit -> t = "hemlock__basis__os__c__liburing__iosqe__async"
  external buffer_select    : unit -> t = "hemlock__basis__os__c__liburing__iosqe__buffer_select"
  external cqe_skip_success : unit -> t = "hemlock__basis__os__c__liburing__iosqe__cqe_skip_success"

  let fixed_file       = fixed_file ()
  let io_drain         = io_drain ()
  let io_link          = io_link ()
  let io_hardlink      = io_hardlink ()
  let async            = async ()
  let buffer_select    = buffer_select ()
  let cqe_skip_success = cqe_skip_success ()
end

module Ioring = struct
  module Setup = struct
    (*****************************************************************************
     * Setup flags IORING_SETUP_*
     *****************************************************************************)

    type t = U32.t

    include (Flags_intf.U32 : Flags_intf.S with type t := t)

    external iopoll             : unit -> t = "hemlock__basis__os__c__liburing__ioring__setup__iopoll"
    external sqpoll             : unit -> t = "hemlock__basis__os__c__liburing__ioring__setup__sqpoll"
    external sq_aff             : unit -> t = "hemlock__basis__os__c__liburing__ioring__setup__sq_aff"
    external cqsize             : unit -> t = "hemlock__basis__os__c__liburing__ioring__setup__cqsize"
    external clamp              : unit -> t = "hemlock__basis__os__c__liburing__ioring__setup__clamp"
    external attach_wq          : unit -> t = "hemlock__basis__os__c__liburing__ioring__setup__attach_wq"
    external r_disabled         : unit -> t = "hemlock__basis__os__c__liburing__ioring__setup__r_disabled"
    external submit_all         : unit -> t = "hemlock__basis__os__c__liburing__ioring__setup__submit_all"
    external coop_taskrun       : unit -> t = "hemlock__basis__os__c__liburing__ioring__setup__coop_taskrun"
    external taskrun_flag       : unit -> t = "hemlock__basis__os__c__liburing__ioring__setup__taskrun_flag"
    external sqe128             : unit -> t = "hemlock__basis__os__c__liburing__ioring__setup__sqe128"
    external cqe32              : unit -> t = "hemlock__basis__os__c__liburing__ioring__setup__cqe32"
    external single_issuer      : unit -> t = "hemlock__basis__os__c__liburing__ioring__setup__single_issuer"
    external defer_taskrun      : unit -> t = "hemlock__basis__os__c__liburing__ioring__setup__defer_taskrun"
    external no_mmap            : unit -> t = "hemlock__basis__os__c__liburing__ioring__setup__no_mmap"
    external registered_fd_only : unit -> t = "hemlock__basis__os__c__liburing__ioring__setup__registered_fd_only"
    external no_sqarray         : unit -> t = "hemlock__basis__os__c__liburing__ioring__setup__no_sqarray"
    external hybrid_iopoll      : unit -> t = "hemlock__basis__os__c__liburing__ioring__setup__hybrid_iopoll"
    external cqe_mixed          : unit -> t = "hemlock__basis__os__c__liburing__ioring__setup__cqe_mixed"
    external sqe_mixed          : unit -> t = "hemlock__basis__os__c__liburing__ioring__setup__sqe_mixed"
    external sq_rewind          : unit -> t = "hemlock__basis__os__c__liburing__ioring__setup__sq_rewind"

    let iopoll             = iopoll ()
    let sqpoll             = sqpoll ()
    let sq_aff             = sq_aff ()
    let cqsize             = cqsize ()
    let clamp              = clamp ()
    let attach_wq          = attach_wq ()
    let r_disabled         = r_disabled ()
    let submit_all         = submit_all ()
    let coop_taskrun       = coop_taskrun ()
    let taskrun_flag       = taskrun_flag ()
    let sqe128             = sqe128 ()
    let cqe32              = cqe32 ()
    let single_issuer      = single_issuer ()
    let defer_taskrun      = defer_taskrun ()
    let no_mmap            = no_mmap ()
    let registered_fd_only = registered_fd_only ()
    let no_sqarray         = no_sqarray ()
    let hybrid_iopoll      = hybrid_iopoll ()
    let cqe_mixed          = cqe_mixed ()
    let sqe_mixed          = sqe_mixed ()
    let sq_rewind          = sq_rewind ()
  end

  module Feat = struct
    (*****************************************************************************
     * Feature flags IORING_FEAT_*
     *****************************************************************************)

    type t = U32.t

    include (Flags_intf.U32 : Flags_intf.S with type t := t)

    external single_mmap     : unit -> t = "hemlock__basis__os__c__liburing__ioring__feat__single_mmap"
    external nodrop          : unit -> t = "hemlock__basis__os__c__liburing__ioring__feat__nodrop"
    external submit_stable   : unit -> t = "hemlock__basis__os__c__liburing__ioring__feat__submit_stable"
    external rw_cur_pos      : unit -> t = "hemlock__basis__os__c__liburing__ioring__feat__rw_cur_pos"
    external cur_personality : unit -> t = "hemlock__basis__os__c__liburing__ioring__feat__cur_personality"
    external fast_poll       : unit -> t = "hemlock__basis__os__c__liburing__ioring__feat__fast_poll"
    external poll_32bits     : unit -> t = "hemlock__basis__os__c__liburing__ioring__feat__poll_32bits"
    external sqpoll_nonfixed : unit -> t = "hemlock__basis__os__c__liburing__ioring__feat__sqpoll_nonfixed"
    external ext_arg         : unit -> t = "hemlock__basis__os__c__liburing__ioring__feat__ext_arg"
    external native_workers  : unit -> t = "hemlock__basis__os__c__liburing__ioring__feat__native_workers"
    external rsrc_tags       : unit -> t = "hemlock__basis__os__c__liburing__ioring__feat__rsrc_tags"
    external cqe_skip        : unit -> t = "hemlock__basis__os__c__liburing__ioring__feat__cqe_skip"
    external linked_file     : unit -> t = "hemlock__basis__os__c__liburing__ioring__feat__linked_file"
    external reg_reg_ring    : unit -> t = "hemlock__basis__os__c__liburing__ioring__feat__reg_reg_ring"
    external recvsend_bundle : unit -> t = "hemlock__basis__os__c__liburing__ioring__feat__recvsend_bundle"
    external min_timeout     : unit -> t = "hemlock__basis__os__c__liburing__ioring__feat__min_timeout"
    external rw_attr         : unit -> t = "hemlock__basis__os__c__liburing__ioring__feat__rw_attr"
    external no_iowait       : unit -> t = "hemlock__basis__os__c__liburing__ioring__feat__no_iowait"

    let single_mmap     = single_mmap ()
    let nodrop          = nodrop ()
    let submit_stable   = submit_stable ()
    let rw_cur_pos      = rw_cur_pos ()
    let cur_personality = cur_personality ()
    let fast_poll       = fast_poll ()
    let poll_32bits     = poll_32bits ()
    let sqpoll_nonfixed = sqpoll_nonfixed ()
    let ext_arg         = ext_arg ()
    let native_workers  = native_workers ()
    let rsrc_tags       = rsrc_tags ()
    let cqe_skip        = cqe_skip ()
    let linked_file     = linked_file ()
    let reg_reg_ring    = reg_reg_ring ()
    let recvsend_bundle = recvsend_bundle ()
    let min_timeout     = min_timeout ()
    let rw_attr         = rw_attr ()
    let no_iowait       = no_iowait ()
  end

  module Cqe_f = struct
    (*****************************************************************************
     * CQE flags IORING_CQE_F_*
     *****************************************************************************)

    type t = U32.t

    include (Flags_intf.U32 : Flags_intf.S with type t := t)

    external buffer        : unit -> t = "hemlock__basis__os__c__liburing__ioring__cqe_f__buffer"
    external more          : unit -> t = "hemlock__basis__os__c__liburing__ioring__cqe_f__more"
    external sock_nonempty : unit -> t = "hemlock__basis__os__c__liburing__ioring__cqe_f__sock_nonempty"
    external notif         : unit -> t = "hemlock__basis__os__c__liburing__ioring__cqe_f__notif"
    external buf_more      : unit -> t = "hemlock__basis__os__c__liburing__ioring__cqe_f__buf_more"
    external skip          : unit -> t = "hemlock__basis__os__c__liburing__ioring__cqe_f__skip"
    external cqe32         : unit -> t = "hemlock__basis__os__c__liburing__ioring__cqe_f__cqe32"
    external tstamp_hw     : unit -> t = "hemlock__basis__os__c__liburing__ioring__cqe_f__tstamp_hw"

    let buffer        = buffer ()
    let more          = more ()
    let sock_nonempty = sock_nonempty ()
    let notif         = notif ()
    let buf_more      = buf_more ()
    let skip          = skip ()
    let cqe32         = cqe32 ()
    let tstamp_hw     = tstamp_hw ()
  end

  module Op = struct
    (*****************************************************************************
     * Opcodes IORING_OP_*
     *****************************************************************************)

    type t = U32.t

    include (Flags_intf.U32 : Flags_intf.S with type t := t)

    external nop              : unit -> t = "hemlock__basis__os__c__liburing__ioring__op__nop"
    external readv            : unit -> t = "hemlock__basis__os__c__liburing__ioring__op__readv"
    external writev           : unit -> t = "hemlock__basis__os__c__liburing__ioring__op__writev"
    external fsync            : unit -> t = "hemlock__basis__os__c__liburing__ioring__op__fsync"
    external read_fixed       : unit -> t = "hemlock__basis__os__c__liburing__ioring__op__read_fixed"
    external write_fixed      : unit -> t = "hemlock__basis__os__c__liburing__ioring__op__write_fixed"
    external poll_add         : unit -> t = "hemlock__basis__os__c__liburing__ioring__op__poll_add"
    external poll_remove      : unit -> t = "hemlock__basis__os__c__liburing__ioring__op__poll_remove"
    external sync_file_range  : unit -> t = "hemlock__basis__os__c__liburing__ioring__op__sync_file_range"
    external sendmsg          : unit -> t = "hemlock__basis__os__c__liburing__ioring__op__sendmsg"
    external recvmsg          : unit -> t = "hemlock__basis__os__c__liburing__ioring__op__recvmsg"
    external timeout          : unit -> t = "hemlock__basis__os__c__liburing__ioring__op__timeout"
    external timeout_remove   : unit -> t = "hemlock__basis__os__c__liburing__ioring__op__timeout_remove"
    external accept           : unit -> t = "hemlock__basis__os__c__liburing__ioring__op__accept"
    external async_cancel     : unit -> t = "hemlock__basis__os__c__liburing__ioring__op__async_cancel"
    external link_timeout     : unit -> t = "hemlock__basis__os__c__liburing__ioring__op__link_timeout"
    external connect          : unit -> t = "hemlock__basis__os__c__liburing__ioring__op__connect"
    external fallocate        : unit -> t = "hemlock__basis__os__c__liburing__ioring__op__fallocate"
    external openat           : unit -> t = "hemlock__basis__os__c__liburing__ioring__op__openat"
    external close            : unit -> t = "hemlock__basis__os__c__liburing__ioring__op__close"
    external files_update     : unit -> t = "hemlock__basis__os__c__liburing__ioring__op__files_update"
    external statx            : unit -> t = "hemlock__basis__os__c__liburing__ioring__op__statx"
    external read             : unit -> t = "hemlock__basis__os__c__liburing__ioring__op__read"
    external write            : unit -> t = "hemlock__basis__os__c__liburing__ioring__op__write"
    external fadvise          : unit -> t = "hemlock__basis__os__c__liburing__ioring__op__fadvise"
    external madvise          : unit -> t = "hemlock__basis__os__c__liburing__ioring__op__madvise"
    external send             : unit -> t = "hemlock__basis__os__c__liburing__ioring__op__send"
    external recv             : unit -> t = "hemlock__basis__os__c__liburing__ioring__op__recv"
    external openat2          : unit -> t = "hemlock__basis__os__c__liburing__ioring__op__openat2"
    external epoll_ctl        : unit -> t = "hemlock__basis__os__c__liburing__ioring__op__epoll_ctl"
    external splice           : unit -> t = "hemlock__basis__os__c__liburing__ioring__op__splice"
    external provide_buffers  : unit -> t = "hemlock__basis__os__c__liburing__ioring__op__provide_buffers"
    external remove_buffers   : unit -> t = "hemlock__basis__os__c__liburing__ioring__op__remove_buffers"
    external tee              : unit -> t = "hemlock__basis__os__c__liburing__ioring__op__tee"
    external shutdown         : unit -> t = "hemlock__basis__os__c__liburing__ioring__op__shutdown"
    external renameat         : unit -> t = "hemlock__basis__os__c__liburing__ioring__op__renameat"
    external unlinkat         : unit -> t = "hemlock__basis__os__c__liburing__ioring__op__unlinkat"
    external mkdirat          : unit -> t = "hemlock__basis__os__c__liburing__ioring__op__mkdirat"
    external symlinkat        : unit -> t = "hemlock__basis__os__c__liburing__ioring__op__symlinkat"
    external linkat           : unit -> t = "hemlock__basis__os__c__liburing__ioring__op__linkat"
    external msg_ring         : unit -> t = "hemlock__basis__os__c__liburing__ioring__op__msg_ring"
    external fsetxattr        : unit -> t = "hemlock__basis__os__c__liburing__ioring__op__fsetxattr"
    external setxattr         : unit -> t = "hemlock__basis__os__c__liburing__ioring__op__setxattr"
    external fgetxattr        : unit -> t = "hemlock__basis__os__c__liburing__ioring__op__fgetxattr"
    external getxattr         : unit -> t = "hemlock__basis__os__c__liburing__ioring__op__getxattr"
    external socket           : unit -> t = "hemlock__basis__os__c__liburing__ioring__op__socket"
    external uring_cmd        : unit -> t = "hemlock__basis__os__c__liburing__ioring__op__uring_cmd"
    external send_zc          : unit -> t = "hemlock__basis__os__c__liburing__ioring__op__send_zc"
    external sendmsg_zc       : unit -> t = "hemlock__basis__os__c__liburing__ioring__op__sendmsg_zc"
    external read_multishot   : unit -> t = "hemlock__basis__os__c__liburing__ioring__op__read_multishot"
    external waitid           : unit -> t = "hemlock__basis__os__c__liburing__ioring__op__waitid"
    external futex_wait       : unit -> t = "hemlock__basis__os__c__liburing__ioring__op__futex_wait"
    external futex_wake       : unit -> t = "hemlock__basis__os__c__liburing__ioring__op__futex_wake"
    external futex_waitv      : unit -> t = "hemlock__basis__os__c__liburing__ioring__op__futex_waitv"
    external fixed_fd_install : unit -> t = "hemlock__basis__os__c__liburing__ioring__op__fixed_fd_install"
    external ftruncate        : unit -> t = "hemlock__basis__os__c__liburing__ioring__op__ftruncate"
    external bind             : unit -> t = "hemlock__basis__os__c__liburing__ioring__op__bind"
    external listen           : unit -> t = "hemlock__basis__os__c__liburing__ioring__op__listen"
    external recv_zc          : unit -> t = "hemlock__basis__os__c__liburing__ioring__op__recv_zc"
    external epoll_wait       : unit -> t = "hemlock__basis__os__c__liburing__ioring__op__epoll_wait"
    external readv_fixed      : unit -> t = "hemlock__basis__os__c__liburing__ioring__op__readv_fixed"
    external writev_fixed     : unit -> t = "hemlock__basis__os__c__liburing__ioring__op__writev_fixed"
    external pipe             : unit -> t = "hemlock__basis__os__c__liburing__ioring__op__pipe"
    external nop128           : unit -> t = "hemlock__basis__os__c__liburing__ioring__op__nop128"
    external uring_cmd128     : unit -> t = "hemlock__basis__os__c__liburing__ioring__op__uring_cmd128"
    external last             : unit -> t = "hemlock__basis__os__c__liburing__ioring__op__last"

    let nop              = nop ()
    let readv            = readv ()
    let writev           = writev ()
    let fsync            = fsync ()
    let read_fixed       = read_fixed ()
    let write_fixed      = write_fixed ()
    let poll_add         = poll_add ()
    let poll_remove      = poll_remove ()
    let sync_file_range  = sync_file_range ()
    let sendmsg          = sendmsg ()
    let recvmsg          = recvmsg ()
    let timeout          = timeout ()
    let timeout_remove   = timeout_remove ()
    let accept           = accept ()
    let async_cancel     = async_cancel ()
    let link_timeout     = link_timeout ()
    let connect          = connect ()
    let fallocate        = fallocate ()
    let openat           = openat ()
    let close            = close ()
    let files_update     = files_update ()
    let statx            = statx ()
    let read             = read ()
    let write            = write ()
    let fadvise          = fadvise ()
    let madvise          = madvise ()
    let send             = send ()
    let recv             = recv ()
    let openat2          = openat2 ()
    let epoll_ctl        = epoll_ctl ()
    let splice           = splice ()
    let provide_buffers  = provide_buffers ()
    let remove_buffers   = remove_buffers ()
    let tee              = tee ()
    let shutdown         = shutdown ()
    let renameat         = renameat ()
    let unlinkat         = unlinkat ()
    let mkdirat          = mkdirat ()
    let symlinkat        = symlinkat ()
    let linkat           = linkat ()
    let msg_ring         = msg_ring ()
    let fsetxattr        = fsetxattr ()
    let setxattr         = setxattr ()
    let fgetxattr        = fgetxattr ()
    let getxattr         = getxattr ()
    let socket           = socket ()
    let uring_cmd        = uring_cmd ()
    let send_zc          = send_zc ()
    let sendmsg_zc       = sendmsg_zc ()
    let read_multishot   = read_multishot ()
    let waitid           = waitid ()
    let futex_wait       = futex_wait ()
    let futex_wake       = futex_wake ()
    let futex_waitv      = futex_waitv ()
    let fixed_fd_install = fixed_fd_install ()
    let ftruncate        = ftruncate ()
    let bind             = bind ()
    let listen           = listen ()
    let recv_zc          = recv_zc ()
    let epoll_wait       = epoll_wait ()
    let readv_fixed      = readv_fixed ()
    let writev_fixed     = writev_fixed ()
    let pipe             = pipe ()
    let nop128           = nop128 ()
    let uring_cmd128     = uring_cmd128 ()
    let last             = last ()
  end

  module Fsync = struct
    (*****************************************************************************
     * Fsync flags (IORING_FSYNC_*
     *****************************************************************************)

    type t = U32.t

    include (Flags_intf.U32 : Flags_intf.S with type t := t)

    external datasync : unit -> t = "hemlock__basis__os__c__liburing__ioring__fsync__datasync"

    let datasync = datasync ()
  end

  module Timeout = struct
    (*****************************************************************************
     * Timeout flags (IORING_TIMEOUT_*
     *****************************************************************************)

    type t = U32.t

    include (Flags_intf.U32 : Flags_intf.S with type t := t)

    external abs           : unit -> t = "hemlock__basis__os__c__liburing__ioring__timeout__abs"
    external update        : unit -> t = "hemlock__basis__os__c__liburing__ioring__timeout__update"
    external boottime      : unit -> t = "hemlock__basis__os__c__liburing__ioring__timeout__boottime"
    external realtime      : unit -> t = "hemlock__basis__os__c__liburing__ioring__timeout__realtime"
    external link_update   : unit -> t = "hemlock__basis__os__c__liburing__ioring__timeout__link_update"
    external etime_success : unit -> t = "hemlock__basis__os__c__liburing__ioring__timeout__etime_success"
    external multishot     : unit -> t = "hemlock__basis__os__c__liburing__ioring__timeout__multishot"
    external clock_mask    : unit -> t = "hemlock__basis__os__c__liburing__ioring__timeout__clock_mask"
    external update_mask   : unit -> t = "hemlock__basis__os__c__liburing__ioring__timeout__update_mask"

    let abs           = abs ()
    let update        = update ()
    let boottime      = boottime ()
    let realtime      = realtime ()
    let link_update   = link_update ()
    let etime_success = etime_success ()
    let multishot     = multishot ()
    let clock_mask    = clock_mask ()
    let update_mask   = update_mask ()
  end

  module Async_cancel = struct
    (*****************************************************************************
     * Async cancel flags (IORING_ASYNC_CANCEL_*
     *****************************************************************************)

    type t = U32.t

    include (Flags_intf.U32 : Flags_intf.S with type t := t)

    external all      : unit -> t = "hemlock__basis__os__c__liburing__ioring__async_cancel__all"
    external fd       : unit -> t = "hemlock__basis__os__c__liburing__ioring__async_cancel__fd"
    external any      : unit -> t = "hemlock__basis__os__c__liburing__ioring__async_cancel__any"
    external fd_fixed : unit -> t = "hemlock__basis__os__c__liburing__ioring__async_cancel__fd_fixed"
    external userdata : unit -> t = "hemlock__basis__os__c__liburing__ioring__async_cancel__userdata"
    external op       : unit -> t = "hemlock__basis__os__c__liburing__ioring__async_cancel__op"

    let all      = all ()
    let fd       = fd ()
    let any      = any ()
    let fd_fixed = fd_fixed ()
    let userdata = userdata ()
    let op       = op ()
  end

  module Recvsend = struct
    (*****************************************************************************
     * Recv/send flags (IORING_RECVSEND_*
     *****************************************************************************)

    type t = U32.t

    include (Flags_intf.U32 : Flags_intf.S with type t := t)

    external poll_first : unit -> t = "hemlock__basis__os__c__liburing__ioring__recvsend__poll_first"
    external fixed_buf  : unit -> t = "hemlock__basis__os__c__liburing__ioring__recvsend__fixed_buf"
    external bundle     : unit -> t = "hemlock__basis__os__c__liburing__ioring__recvsend__bundle"

    let poll_first = poll_first ()
    let fixed_buf  = fixed_buf ()
    let bundle     = bundle ()
  end

  module Poll = struct
    (*****************************************************************************
     * Poll flags (IORING_POLL_ADD_*
     *****************************************************************************)

    type t = U32.t

    include (Flags_intf.U32 : Flags_intf.S with type t := t)

    external add_multi        : unit -> t = "hemlock__basis__os__c__liburing__ioring__poll__add_multi"
    external update_events    : unit -> t = "hemlock__basis__os__c__liburing__ioring__poll__update_events"
    external update_user_data : unit -> t = "hemlock__basis__os__c__liburing__ioring__poll__update_user_data"
    external add_level        : unit -> t = "hemlock__basis__os__c__liburing__ioring__poll__add_level"

    let add_multi        = add_multi ()
    let update_events    = update_events ()
    let update_user_data = update_user_data ()
    let add_level        = add_level ()
  end

  module Msg = struct
    (*****************************************************************************
     * Msg ring op types (IORING_MSG_*
     *****************************************************************************)

    type t = U32.t

    include (Flags_intf.U32 : Flags_intf.S with type t := t)

    external data    : unit -> t = "hemlock__basis__os__c__liburing__ioring__msg__data"
    external send_fd : unit -> t = "hemlock__basis__os__c__liburing__ioring__msg__send_fd"

    let data    = data ()
    let send_fd = send_fd ()
  end

  module Msg_ring = struct
    (*****************************************************************************
     * MSG_RING flags (IORING_MSG_RING_*
     *****************************************************************************)

    type t = U32.t

    include (Flags_intf.U32 : Flags_intf.S with type t := t)

    external cqe_skip   : unit -> t = "hemlock__basis__os__c__liburing__ioring__msg_ring__cqe_skip"
    external flags_pass : unit -> t = "hemlock__basis__os__c__liburing__ioring__msg_ring__flags_pass"

    let cqe_skip   = cqe_skip ()
    let flags_pass = flags_pass ()
  end

  module Send_zc = struct
    (*****************************************************************************
     * Send ZC flags (IORING_SEND_ZC_*
     *****************************************************************************)

    type t = U32.t

    include (Flags_intf.U32 : Flags_intf.S with type t := t)

    external report_usage : unit -> t = "hemlock__basis__os__c__liburing__ioring__send_zc__report_usage"

    let report_usage = report_usage ()
  end

  module Enter = struct
    (*****************************************************************************
     * Enter flags (IORING_ENTER_*
     *****************************************************************************)

    type t = U32.t

    include (Flags_intf.U32 : Flags_intf.S with type t := t)

    external getevents       : unit -> t = "hemlock__basis__os__c__liburing__ioring__enter__getevents"
    external sq_wakeup       : unit -> t = "hemlock__basis__os__c__liburing__ioring__enter__sq_wakeup"
    external sq_wait         : unit -> t = "hemlock__basis__os__c__liburing__ioring__enter__sq_wait"
    external ext_arg         : unit -> t = "hemlock__basis__os__c__liburing__ioring__enter__ext_arg"
    external registered_ring : unit -> t = "hemlock__basis__os__c__liburing__ioring__enter__registered_ring"
    external abs_timer       : unit -> t = "hemlock__basis__os__c__liburing__ioring__enter__abs_timer"
    external ext_arg_reg     : unit -> t = "hemlock__basis__os__c__liburing__ioring__enter__ext_arg_reg"
    external no_iowait       : unit -> t = "hemlock__basis__os__c__liburing__ioring__enter__no_iowait"

    let getevents       = getevents ()
    let sq_wakeup       = sq_wakeup ()
    let sq_wait         = sq_wait ()
    let ext_arg         = ext_arg ()
    let registered_ring = registered_ring ()
    let abs_timer       = abs_timer ()
    let ext_arg_reg     = ext_arg_reg ()
    let no_iowait       = no_iowait ()
  end

  module Register = struct
    (*****************************************************************************
     * Register opcodes (IORING_REGISTER_*
     *****************************************************************************)

    type t = U32.t

    include (Flags_intf.U32 : Flags_intf.S with type t := t)

    external buffers          : unit -> t = "hemlock__basis__os__c__liburing__ioring__register__buffers"
    external files            : unit -> t = "hemlock__basis__os__c__liburing__ioring__register__files"
    external eventfd          : unit -> t = "hemlock__basis__os__c__liburing__ioring__register__eventfd"
    external files_update     : unit -> t = "hemlock__basis__os__c__liburing__ioring__register__files_update"
    external eventfd_async    : unit -> t = "hemlock__basis__os__c__liburing__ioring__register__eventfd_async"
    external probe            : unit -> t = "hemlock__basis__os__c__liburing__ioring__register__probe"
    external personality      : unit -> t = "hemlock__basis__os__c__liburing__ioring__register__personality"
    external restrictions     : unit -> t = "hemlock__basis__os__c__liburing__ioring__register__restrictions"
    external enable_rings     : unit -> t = "hemlock__basis__os__c__liburing__ioring__register__enable_rings"
    external files2           : unit -> t = "hemlock__basis__os__c__liburing__ioring__register__files2"
    external files_update2    : unit -> t = "hemlock__basis__os__c__liburing__ioring__register__files_update2"
    external buffers2         : unit -> t = "hemlock__basis__os__c__liburing__ioring__register__buffers2"
    external buffers_update   : unit -> t = "hemlock__basis__os__c__liburing__ioring__register__buffers_update"
    external iowq_aff         : unit -> t = "hemlock__basis__os__c__liburing__ioring__register__iowq_aff"
    external iowq_max_workers : unit -> t = "hemlock__basis__os__c__liburing__ioring__register__iowq_max_workers"
    external ring_fds         : unit -> t = "hemlock__basis__os__c__liburing__ioring__register__ring_fds"
    external pbuf_ring        : unit -> t = "hemlock__basis__os__c__liburing__ioring__register__pbuf_ring"
    external sync_cancel      : unit -> t = "hemlock__basis__os__c__liburing__ioring__register__sync_cancel"
    external file_alloc_range : unit -> t = "hemlock__basis__os__c__liburing__ioring__register__file_alloc_range"
    external pbuf_status    : unit -> t = "hemlock__basis__os__c__liburing__ioring__register__pbuf_status"
    external napi           : unit -> t = "hemlock__basis__os__c__liburing__ioring__register__napi"
    external clock          : unit -> t = "hemlock__basis__os__c__liburing__ioring__register__clock"
    external clone_buffers  : unit -> t = "hemlock__basis__os__c__liburing__ioring__register__clone_buffers"
    external send_msg_ring       : unit -> t = "hemlock__basis__os__c__liburing__ioring__register__send_msg_ring"
    external zcrx_ifq            : unit -> t = "hemlock__basis__os__c__liburing__ioring__register__zcrx_ifq"
    external resize_rings        : unit -> t = "hemlock__basis__os__c__liburing__ioring__register__resize_rings"
    external mem_region          : unit -> t = "hemlock__basis__os__c__liburing__ioring__register__mem_region"
    external query               : unit -> t = "hemlock__basis__os__c__liburing__ioring__register__query"
    external last                : unit -> t = "hemlock__basis__os__c__liburing__ioring__register__last"
    external use_registered_ring : unit -> t = "hemlock__basis__os__c__liburing__ioring__register__use_registered_ring"

    let buffers              = buffers ()
    let files                = files ()
    let eventfd              = eventfd ()
    let files_update         = files_update ()
    let eventfd_async        = eventfd_async ()
    let probe                = probe ()
    let personality          = personality ()
    let restrictions         = restrictions ()
    let enable_rings         = enable_rings ()
    let files2               = files2 ()
    let files_update2        = files_update2 ()
    let buffers2             = buffers2 ()
    let buffers_update       = buffers_update ()
    let iowq_aff             = iowq_aff ()
    let iowq_max_workers     = iowq_max_workers ()
    let ring_fds             = ring_fds ()
    let pbuf_ring            = pbuf_ring ()
    let sync_cancel          = sync_cancel ()
    let file_alloc_range     = file_alloc_range ()
    let pbuf_status          = pbuf_status ()
    let napi                 = napi ()
    let clock                = clock ()
    let clone_buffers        = clone_buffers ()
    let send_msg_ring        = send_msg_ring ()
    let zcrx_ifq             = zcrx_ifq ()
    let resize_rings         = resize_rings ()
    let mem_region           = mem_region ()
    let query                = query ()
    let last                 = last ()
    let use_registered_ring  = use_registered_ring ()
  end

  module Unregister = struct
    (*****************************************************************************
     * Unregister opcodes (IORING_UNREGISTER_*
     *****************************************************************************)

    type t = Register.t

    include (Flags_intf.U32 : Flags_intf.S with type t := t)

    external buffers     : unit -> t = "hemlock__basis__os__c__liburing__ioring__unregister__buffers"
    external files       : unit -> t = "hemlock__basis__os__c__liburing__ioring__unregister__files"
    external eventfd     : unit -> t = "hemlock__basis__os__c__liburing__ioring__unregister__eventfd"
    external personality : unit -> t = "hemlock__basis__os__c__liburing__ioring__unregister__personality"
    external iowq_aff   : unit -> t = "hemlock__basis__os__c__liburing__ioring__unregister__iowq_aff"
    external ring_fds    : unit -> t = "hemlock__basis__os__c__liburing__ioring__unregister__ring_fds"
    external pbuf_ring   : unit -> t = "hemlock__basis__os__c__liburing__ioring__unregister__pbuf_ring"
    external napi        : unit -> t = "hemlock__basis__os__c__liburing__ioring__unregister__napi"

    let buffers     = buffers ()
    let files       = files ()
    let eventfd     = eventfd ()
    let personality = personality ()
    let iowq_aff   = iowq_aff ()
    let ring_fds    = ring_fds ()
    let pbuf_ring   = pbuf_ring ()
    let napi        = napi ()
  end

  module Restriction = struct
    (*****************************************************************************
     * Restriction opcodes (IORING_RESTRICTION_*
     *****************************************************************************)

    type t = U32.t

    include (Flags_intf.U32 : Flags_intf.S with type t := t)

    external register_op        : unit -> t = "hemlock__basis__os__c__liburing__ioring__restriction__register_op"
    external sqe_op             : unit -> t = "hemlock__basis__os__c__liburing__ioring__restriction__sqe_op"
    external sqe_flags_allowed  : unit -> t = "hemlock__basis__os__c__liburing__ioring__restriction__sqe_flags_allowed"
    external sqe_flags_required : unit -> t = "hemlock__basis__os__c__liburing__ioring__restriction__sqe_flags_required"
    external last               : unit -> t = "hemlock__basis__os__c__liburing__ioring__restriction__last"

    let register_op        = register_op ()
    let sqe_op             = sqe_op ()
    let sqe_flags_allowed  = sqe_flags_allowed ()
    let sqe_flags_required = sqe_flags_required ()
    let last               = last ()
  end
end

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

module Io_uring = struct
  type t

  module Sqe = struct
    type t

    external set_data64: user_data -> t -> unit
      = "hemlock__basis__os__c__liburing__io_uring__sqe__set_data64"

    external prep_nop: t -> unit
      = "hemlock__basis__os__c__liburing__io_uring__sqe__prep_nop"

    external prep_read: offset -> nbytes -> buf -> fd -> t -> unit
      = "hemlock__basis__os__c__liburing__io_uring__sqe__prep_read"

    external prep_write: offset -> nbytes -> buf -> fd -> t -> unit
      = "hemlock__basis__os__c__liburing__io_uring__sqe__prep_write"

    external prep_openat: mode -> Fcntl.O.t -> path -> dfd -> t -> unit
      = "hemlock__basis__os__c__liburing__io_uring__sqe__prep_openat"

    external prep_close: fd -> t -> unit
      = "hemlock__basis__os__c__liburing__io_uring__sqe__prep_close"

    external prep_fsync: Ioring.Fsync.t -> fd -> t -> unit
      = "hemlock__basis__os__c__liburing__io_uring__sqe__prep_fsync"

    external prep_poll_add: poll_mask -> fd -> t -> unit
      = "hemlock__basis__os__c__liburing__io_uring__sqe__prep_poll_add"

    external prep_cancel64: Ioring.Async_cancel.t -> user_data -> t -> unit
      = "hemlock__basis__os__c__liburing__io_uring__sqe__prep_cancel64"

    external prep_cancel_fd: Ioring.Async_cancel.t -> fd -> t -> unit
      = "hemlock__basis__os__c__liburing__io_uring__sqe__prep_cancel_fd"

    external prep_connect: Sockaddr.sockaddr -> fd -> t -> unit
      = "hemlock__basis__os__c__liburing__io_uring__sqe__prep_connect"

    external prep_accept: Socket.Sock.t -> Sockaddr.sockaddr -> fd -> t -> unit
      = "hemlock__basis__os__c__liburing__io_uring__sqe__prep_accept"

    external prep_recv: Socket.Msg.t -> len -> buf -> sockfd -> t -> unit
      = "hemlock__basis__os__c__liburing__io_uring__sqe__prep_recv"

    external prep_send: Socket.Msg.t -> len -> buf -> sockfd -> t -> unit
      = "hemlock__basis__os__c__liburing__io_uring__sqe__prep_send"

    external prep_timeout: Ioring.Timeout.t -> count -> tv_nsec -> tv_sec -> t -> unit
      = "hemlock__basis__os__c__liburing__io_uring__sqe__prep_timeout"

    external prep_link_timeout: Ioring.Timeout.t -> tv_nsec -> tv_sec -> t -> unit
      = "hemlock__basis__os__c__liburing__io_uring__sqe__prep_link_timeout"

    external prep_splice:
      splice_flags -> nbytes -> off_out -> fd_out -> off_in -> fd_in -> t -> unit
      = "hemlock__basis__os__c__liburing__io_uring__sqe__prep_splice"
        "hemlock__basis__os__c__liburing__io_uring__sqe__prep_splice_native"

    external prep_renameat:
      Fcntl.At.t -> newpath -> newdirfd -> oldpath -> olddirfd -> t -> unit
      = "hemlock__basis__os__c__liburing__io_uring__sqe__prep_renameat"
        "hemlock__basis__os__c__liburing__io_uring__sqe__prep_renameat_native"

    external prep_unlinkat: Fcntl.At.t -> path -> dfd -> t -> unit
      = "hemlock__basis__os__c__liburing__io_uring__sqe__prep_unlinkat"

    external prep_mkdirat: mode -> path -> dfd -> t -> unit
      = "hemlock__basis__os__c__liburing__io_uring__sqe__prep_mkdirat"
  end

  module Cqe = struct
    type t

    external res: t -> (res, errno) result
      = "hemlock__basis__os__c__liburing__io_uring__cqe__res"

    external flags: t -> Ioring.Cqe_f.t
      = "hemlock__basis__os__c__liburing__io_uring__cqe__flags"

    external get_data64: t -> user_data
      = "hemlock__basis__os__c__liburing__io_uring__cqe__get_data64"
  end

  module Restriction = struct
    (*****************************************************************************
     * Restriction (struct io_uring_restriction)
     *****************************************************************************)

    type t

    external make_register_op : Ioring.Register.t -> t
      = "hemlock__basis__os__c__liburing__io_uring__restriction__make_register_op"

    external make_sqe_op : Ioring.Op.t -> t
      = "hemlock__basis__os__c__liburing__io_uring__restriction__make_sqe_op"

    external make_sqe_flags_allowed : Iosqe.t -> t
      = "hemlock__basis__os__c__liburing__io_uring__restriction__make_sqe_flags_allowed"

    external make_sqe_flags_required : Iosqe.t -> t
      = "hemlock__basis__os__c__liburing__io_uring__restriction__make_sqe_flags_required"

    external to_bytes : t list -> buf * nr_args
      = "hemlock__basis__os__c__liburing__io_uring__restriction__to_bytes"
  end

  module Attr_pi = struct
    (*****************************************************************************
     * Attr_pi (struct io_uring_attr_pi)
     *****************************************************************************)

    type t

    external make : unit -> t
      = "hemlock__basis__os__c__liburing__io_uring__attr_pi__make"

    external set_flags   : U32.t -> t -> unit
      = "hemlock__basis__os__c__liburing__io_uring__attr_pi__set_flags"
    external set_app_tag : U32.t -> t -> unit
      = "hemlock__basis__os__c__liburing__io_uring__attr_pi__set_app_tag"
    external set_len     : U32.t -> t -> unit
      = "hemlock__basis__os__c__liburing__io_uring__attr_pi__set_len"
    external set_addr    : U64.t -> t -> unit
      = "hemlock__basis__os__c__liburing__io_uring__attr_pi__set_addr"
    external set_seed    : U64.t -> t -> unit
      = "hemlock__basis__os__c__liburing__io_uring__attr_pi__set_seed"
  end

  module Files_update = struct
    (*****************************************************************************
     * Files_update (struct io_uring_files_update)
     *****************************************************************************)

    type t

    external make : unit -> t
      = "hemlock__basis__os__c__liburing__io_uring__files_update__make"

    external set_offset : U32.t -> t -> unit
      = "hemlock__basis__os__c__liburing__io_uring__files_update__set_offset"
    external set_fds    : U64.t -> t -> unit
      = "hemlock__basis__os__c__liburing__io_uring__files_update__set_fds"
  end

  module Rsrc_register = struct
    (*****************************************************************************
     * Rsrc_register (struct io_uring_rsrc_register)
     *****************************************************************************)

    type t

    external make : unit -> t
      = "hemlock__basis__os__c__liburing__io_uring__rsrc_register__make"

    external set_nr    : U32.t -> t -> unit
      = "hemlock__basis__os__c__liburing__io_uring__rsrc_register__set_nr"
    external set_flags : U32.t -> t -> unit
      = "hemlock__basis__os__c__liburing__io_uring__rsrc_register__set_flags"
    external set_data  : U64.t -> t -> unit
      = "hemlock__basis__os__c__liburing__io_uring__rsrc_register__set_data"
    external set_tags  : U64.t -> t -> unit
      = "hemlock__basis__os__c__liburing__io_uring__rsrc_register__set_tags"
  end

  module Rsrc_update = struct
    (*****************************************************************************
     * Rsrc_update (struct io_uring_rsrc_update)
     *****************************************************************************)

    type t

    external make : unit -> t
      = "hemlock__basis__os__c__liburing__io_uring__rsrc_update__make"

    external set_offset : U32.t -> t -> unit
      = "hemlock__basis__os__c__liburing__io_uring__rsrc_update__set_offset"
    external set_data   : U64.t -> t -> unit
      = "hemlock__basis__os__c__liburing__io_uring__rsrc_update__set_data"
  end

  module Rsrc_update2 = struct
    (*****************************************************************************
     * Rsrc_update2 (struct io_uring_rsrc_update2)
     *****************************************************************************)

    type t

    external make : unit -> t
      = "hemlock__basis__os__c__liburing__io_uring__rsrc_update2__make"

    external set_offset : U32.t -> t -> unit
      = "hemlock__basis__os__c__liburing__io_uring__rsrc_update2__set_offset"
    external set_data   : U64.t -> t -> unit
      = "hemlock__basis__os__c__liburing__io_uring__rsrc_update2__set_data"
    external set_tags   : U64.t -> t -> unit
      = "hemlock__basis__os__c__liburing__io_uring__rsrc_update2__set_tags"
    external set_nr     : U32.t -> t -> unit
      = "hemlock__basis__os__c__liburing__io_uring__rsrc_update2__set_nr"
  end

  module Probe = struct
    (*****************************************************************************
     * Probe (struct io_uring_probe)
     *****************************************************************************)

    type ring = t
    type t

    external get_probe_ring : ring -> (t, errno) result
      = "hemlock__basis__os__c__liburing__io_uring__probe__get_probe_ring"

    external get_probe : unit -> (t, errno) result
      = "hemlock__basis__os__c__liburing__io_uring__probe__get_probe"

    external get_last_op : t -> Ioring.Op.t
      = "hemlock__basis__os__c__liburing__io_uring__probe__last_op"

    external get_ops_len : t -> U32.t
      = "hemlock__basis__os__c__liburing__io_uring__probe__ops_len"

    external op_supported : Ioring.Op.t -> t -> bool
      = "hemlock__basis__os__c__liburing__io_uring__probe__op_supported"
  end

  module Buf_reg = struct
    (*****************************************************************************
     * Buf_reg (struct io_uring_buf_reg)
     *****************************************************************************)

    type t

    external make : unit -> t
      = "hemlock__basis__os__c__liburing__io_uring__buf_reg__make"

    external set_ring_addr    : U64.t -> t -> unit
      = "hemlock__basis__os__c__liburing__io_uring__buf_reg__set_ring_addr"
    external set_ring_entries : U32.t -> t -> unit
      = "hemlock__basis__os__c__liburing__io_uring__buf_reg__set_ring_entries"
    external set_bgid         : U32.t -> t -> unit
      = "hemlock__basis__os__c__liburing__io_uring__buf_reg__set_bgid"
    external set_flags        : U32.t -> t -> unit
      = "hemlock__basis__os__c__liburing__io_uring__buf_reg__set_flags"
  end

  module Buf_status = struct
    (*****************************************************************************
     * Buf_status (struct io_uring_buf_status)
     *****************************************************************************)

    type t

    external make : unit -> t
      = "hemlock__basis__os__c__liburing__io_uring__buf_status__make"

    external set_buf_group : U32.t -> t -> unit
      = "hemlock__basis__os__c__liburing__io_uring__buf_status__set_buf_group"

    external get_head : t -> U32.t
      = "hemlock__basis__os__c__liburing__io_uring__buf_status__head"
  end

  module Buf_ring = struct
    (*****************************************************************************
     * Buf_ring (struct io_uring_buf_ring)
     *****************************************************************************)

    type ring = t
    type t

    external setup : U32.t -> U32.t -> U32.t -> ring -> (t, errno) result
      = "hemlock__basis__os__c__liburing__io_uring__buf_ring__setup"

    external free : U32.t -> U32.t -> t -> ring -> (res, errno) result
      = "hemlock__basis__os__c__liburing__io_uring__buf_ring__free"

    external add : U32.t -> U32.t -> buf -> U32.t -> U32.t -> t -> unit
      = "hemlock__basis__os__c__liburing__io_uring__buf_ring__add"
        "hemlock__basis__os__c__liburing__io_uring__buf_ring__add_native"

    external advance : U32.t -> t -> unit
      = "hemlock__basis__os__c__liburing__io_uring__buf_ring__advance"
  end

  module Napi = struct
    (*****************************************************************************
     * Napi (struct io_uring_napi)
     *****************************************************************************)

    type t

    external make : unit -> t
      = "hemlock__basis__os__c__liburing__io_uring__napi__make"

    external set_busy_poll_to     : U32.t -> t -> unit
      = "hemlock__basis__os__c__liburing__io_uring__napi__set_busy_poll_to"
    external set_prefer_busy_poll : bool -> t -> unit
      = "hemlock__basis__os__c__liburing__io_uring__napi__set_prefer_busy_poll"

    external get_busy_poll_to     : t -> U32.t
      = "hemlock__basis__os__c__liburing__io_uring__napi__busy_poll_to"
    external get_prefer_busy_poll : t -> bool
      = "hemlock__basis__os__c__liburing__io_uring__napi__prefer_busy_poll"
  end

  module Clock_register = struct
    (*****************************************************************************
     * Clock_register (struct io_uring_clock_register)
     *****************************************************************************)

    type t

    external make : unit -> t
      = "hemlock__basis__os__c__liburing__io_uring__clock_register__make"

    external set_clockid : U32.t -> t -> unit
      = "hemlock__basis__os__c__liburing__io_uring__clock_register__set_clockid"
  end

  module Clone_buffers = struct
    (*****************************************************************************
     * Clone_buffers (struct io_uring_clone_buffers)
     *****************************************************************************)

    type t

    external make : unit -> t
      = "hemlock__basis__os__c__liburing__io_uring__clone_buffers__make"

    external set_src_fd  : fd -> t -> unit
      = "hemlock__basis__os__c__liburing__io_uring__clone_buffers__set_src_fd"
    external set_flags   : U32.t -> t -> unit
      = "hemlock__basis__os__c__liburing__io_uring__clone_buffers__set_flags"
    external set_src_off : U32.t -> t -> unit
      = "hemlock__basis__os__c__liburing__io_uring__clone_buffers__set_src_off"
    external set_dst_off : U32.t -> t -> unit
      = "hemlock__basis__os__c__liburing__io_uring__clone_buffers__set_dst_off"
    external set_nr      : U32.t -> t -> unit
      = "hemlock__basis__os__c__liburing__io_uring__clone_buffers__set_nr"
  end

  module Sync_cancel_reg = struct
    (*****************************************************************************
     * Sync_cancel_reg (struct io_uring_sync_cancel_reg)
     *****************************************************************************)

    type t

    external make : unit -> t
      = "hemlock__basis__os__c__liburing__io_uring__sync_cancel_reg__make"

    external set_addr            : U64.t -> t -> unit
      = "hemlock__basis__os__c__liburing__io_uring__sync_cancel_reg__set_addr"
    external set_fd              : fd -> t -> unit
      = "hemlock__basis__os__c__liburing__io_uring__sync_cancel_reg__set_fd"
    external set_flags           : U32.t -> t -> unit
      = "hemlock__basis__os__c__liburing__io_uring__sync_cancel_reg__set_flags"
    external set_timeout_tv_sec  : I64.t -> t -> unit
      = "hemlock__basis__os__c__liburing__io_uring__sync_cancel_reg__set_timeout_tv_sec"
    external set_timeout_tv_nsec : I64.t -> t -> unit
      = "hemlock__basis__os__c__liburing__io_uring__sync_cancel_reg__set_timeout_tv_nsec"
    external set_opcode          : U32.t -> t -> unit
      = "hemlock__basis__os__c__liburing__io_uring__sync_cancel_reg__set_opcode"
  end

  module File_index_range = struct
    (*****************************************************************************
     * File_index_range (struct io_uring_file_index_range)
     *****************************************************************************)

    type t

    external make : unit -> t
      = "hemlock__basis__os__c__liburing__io_uring__file_index_range__make"

    external set_off : U32.t -> t -> unit
      = "hemlock__basis__os__c__liburing__io_uring__file_index_range__set_off"
    external set_len : U32.t -> t -> unit
      = "hemlock__basis__os__c__liburing__io_uring__file_index_range__set_len"
  end

  module Region_desc = struct
    (*****************************************************************************
     * Region_desc (struct io_uring_region_desc)
     *****************************************************************************)

    type t

    external make : unit -> t
      = "hemlock__basis__os__c__liburing__io_uring__region_desc__make"

    external set_user_addr : U64.t -> t -> unit
      = "hemlock__basis__os__c__liburing__io_uring__region_desc__set_user_addr"
    external set_size      : U64.t -> t -> unit
      = "hemlock__basis__os__c__liburing__io_uring__region_desc__set_size"
    external set_flags     : U32.t -> t -> unit
      = "hemlock__basis__os__c__liburing__io_uring__region_desc__set_flags"

    external get_id          : t -> U32.t
      = "hemlock__basis__os__c__liburing__io_uring__region_desc__id"
    external get_mmap_offset : t -> U64.t
      = "hemlock__basis__os__c__liburing__io_uring__region_desc__mmap_offset"

    external addr : t -> U64.t
      = "hemlock__basis__os__c__liburing__io_uring__region_desc__addr"
  end

  module Mem_region_reg = struct
    (*****************************************************************************
     * Mem_region_reg (struct io_uring_mem_region_reg)
     *****************************************************************************)

    type t

    external make : unit -> t
      = "hemlock__basis__os__c__liburing__io_uring__mem_region_reg__make"

    external set_region_uptr : U64.t -> t -> unit
      = "hemlock__basis__os__c__liburing__io_uring__mem_region_reg__set_region_uptr"
    external set_flags       : U64.t -> t -> unit
      = "hemlock__basis__os__c__liburing__io_uring__mem_region_reg__set_flags"
  end

  module Zcrx_area_reg = struct
    (*****************************************************************************
     * Zcrx_area_reg (struct io_uring_zcrx_area_reg)
     *****************************************************************************)

    type t

    external make : unit -> t
      = "hemlock__basis__os__c__liburing__io_uring__zcrx_area_reg__make"

    external set_addr      : U64.t -> t -> unit
      = "hemlock__basis__os__c__liburing__io_uring__zcrx_area_reg__set_addr"
    external set_len       : U64.t -> t -> unit
      = "hemlock__basis__os__c__liburing__io_uring__zcrx_area_reg__set_len"
    external set_flags     : U32.t -> t -> unit
      = "hemlock__basis__os__c__liburing__io_uring__zcrx_area_reg__set_flags"
    external set_dmabuf_fd : U32.t -> t -> unit
      = "hemlock__basis__os__c__liburing__io_uring__zcrx_area_reg__set_dmabuf_fd"

    external get_rq_area_token : t -> U64.t
      = "hemlock__basis__os__c__liburing__io_uring__zcrx_area_reg__rq_area_token"

    external addr_of : t -> U64.t
      = "hemlock__basis__os__c__liburing__io_uring__zcrx_area_reg__addr_of"
  end

  module Zcrx_ifq_reg = struct
    (*****************************************************************************
     * Zcrx_ifq_reg (struct io_uring_zcrx_ifq_reg)
     *****************************************************************************)

    type t

    external make : unit -> t
      = "hemlock__basis__os__c__liburing__io_uring__zcrx_ifq_reg__make"

    external set_if_idx     : U32.t -> t -> unit
      = "hemlock__basis__os__c__liburing__io_uring__zcrx_ifq_reg__set_if_idx"
    external set_if_rxq     : U32.t -> t -> unit
      = "hemlock__basis__os__c__liburing__io_uring__zcrx_ifq_reg__set_if_rxq"
    external set_rq_entries : U32.t -> t -> unit
      = "hemlock__basis__os__c__liburing__io_uring__zcrx_ifq_reg__set_rq_entries"
    external set_flags      : U32.t -> t -> unit
      = "hemlock__basis__os__c__liburing__io_uring__zcrx_ifq_reg__set_flags"
    external set_area_ptr   : U64.t -> t -> unit
      = "hemlock__basis__os__c__liburing__io_uring__zcrx_ifq_reg__set_area_ptr"
    external set_region_ptr : U64.t -> t -> unit
      = "hemlock__basis__os__c__liburing__io_uring__zcrx_ifq_reg__set_region_ptr"

    external get_zcrx_id      : t -> U32.t
      = "hemlock__basis__os__c__liburing__io_uring__zcrx_ifq_reg__zcrx_id"
    external get_offsets_head : t -> U32.t
      = "hemlock__basis__os__c__liburing__io_uring__zcrx_ifq_reg__offsets_head"
    external get_offsets_tail : t -> U32.t
      = "hemlock__basis__os__c__liburing__io_uring__zcrx_ifq_reg__offsets_tail"
    external get_offsets_rqes : t -> U32.t
      = "hemlock__basis__os__c__liburing__io_uring__zcrx_ifq_reg__offsets_rqes"
  end

  module Getevents_arg = struct
    (*****************************************************************************
     * Getevents_arg (struct io_uring_getevents_arg)
     *****************************************************************************)

    type t

    external make : unit -> t
      = "hemlock__basis__os__c__liburing__io_uring__getevents_arg__make"

    external set_sigmask       : U64.t -> t -> unit
      = "hemlock__basis__os__c__liburing__io_uring__getevents_arg__set_sigmask"
    external set_sigmask_sz    : U32.t -> t -> unit
      = "hemlock__basis__os__c__liburing__io_uring__getevents_arg__set_sigmask_sz"
    external set_min_wait_usec : U32.t -> t -> unit
      = "hemlock__basis__os__c__liburing__io_uring__getevents_arg__set_min_wait_usec"
    external set_ts            : U64.t -> t -> unit
      = "hemlock__basis__os__c__liburing__io_uring__getevents_arg__set_ts"
  end

  module Reg_wait = struct
    (*****************************************************************************
     * Reg_wait (struct io_uring_reg_wait)
     *****************************************************************************)

    type t

    external make : unit -> t
      = "hemlock__basis__os__c__liburing__io_uring__reg_wait__make"

    external set_ts_tv_sec     : I64.t -> t -> unit
      = "hemlock__basis__os__c__liburing__io_uring__reg_wait__set_ts_tv_sec"
    external set_ts_tv_nsec    : I64.t -> t -> unit
      = "hemlock__basis__os__c__liburing__io_uring__reg_wait__set_ts_tv_nsec"
    external set_min_wait_usec : U32.t -> t -> unit
      = "hemlock__basis__os__c__liburing__io_uring__reg_wait__set_min_wait_usec"
    external set_flags         : U32.t -> t -> unit
      = "hemlock__basis__os__c__liburing__io_uring__reg_wait__set_flags"
    external set_sigmask       : U64.t -> t -> unit
      = "hemlock__basis__os__c__liburing__io_uring__reg_wait__set_sigmask"
    external set_sigmask_sz    : U32.t -> t -> unit
      = "hemlock__basis__os__c__liburing__io_uring__reg_wait__set_sigmask_sz"
  end

  module Recvmsg_out = struct
    (*****************************************************************************
     * Recvmsg_out (struct io_uring_recvmsg_out)
     *****************************************************************************)

    type t

    external of_buf : buf -> t
      = "hemlock__basis__os__c__liburing__io_uring__recvmsg_out__of_buf"

    external get_namelen    : t -> U32.t
      = "hemlock__basis__os__c__liburing__io_uring__recvmsg_out__namelen"
    external get_controllen : t -> U32.t
      = "hemlock__basis__os__c__liburing__io_uring__recvmsg_out__controllen"
    external get_payloadlen : t -> U32.t
      = "hemlock__basis__os__c__liburing__io_uring__recvmsg_out__payloadlen"
    external get_flags      : t -> U32.t
      = "hemlock__basis__os__c__liburing__io_uring__recvmsg_out__flags"
  end

  module Zcrx_rqe = struct
    (*****************************************************************************
     * Zcrx_rqe (struct io_uring_zcrx_rqe)
     *****************************************************************************)

    type t

    external make : unit -> t
      = "hemlock__basis__os__c__liburing__io_uring__zcrx_rqe__make"

    external set_off : U64.t -> t -> unit
      = "hemlock__basis__os__c__liburing__io_uring__zcrx_rqe__set_off"
    external set_len : U32.t -> t -> unit
      = "hemlock__basis__os__c__liburing__io_uring__zcrx_rqe__set_len"

    external get_off : t -> U64.t
      = "hemlock__basis__os__c__liburing__io_uring__zcrx_rqe__off"
    external get_len : t -> U32.t
      = "hemlock__basis__os__c__liburing__io_uring__zcrx_rqe__len"
  end

  module Zcrx_cqe = struct
    (*****************************************************************************
     * Zcrx_cqe (struct io_uring_zcrx_cqe)
     *****************************************************************************)

    type t

    external make : unit -> t
      = "hemlock__basis__os__c__liburing__io_uring__zcrx_cqe__make"

    external set_off : U64.t -> t -> unit
      = "hemlock__basis__os__c__liburing__io_uring__zcrx_cqe__set_off"

    external get_off : t -> U64.t
      = "hemlock__basis__os__c__liburing__io_uring__zcrx_cqe__off"
  end

  module Params = struct
    (*****************************************************************************
     * Params (struct io_uring_params)
     *****************************************************************************)

    type t

    external make : unit -> t
      = "hemlock__basis__os__c__liburing__io_uring__params__make"

    external set_flags          : Ioring.Setup.t -> t -> unit
      = "hemlock__basis__os__c__liburing__io_uring__params__set_flags"
    external set_sq_thread_cpu  : U32.t -> t -> unit
      = "hemlock__basis__os__c__liburing__io_uring__params__set_sq_thread_cpu"
    external set_sq_thread_idle : U32.t -> t -> unit
      = "hemlock__basis__os__c__liburing__io_uring__params__set_sq_thread_idle"
    external set_wq_fd          : fd -> t -> unit
      = "hemlock__basis__os__c__liburing__io_uring__params__set_wq_fd"

    external get_sq_entries : t -> U32.t
      = "hemlock__basis__os__c__liburing__io_uring__params__sq_entries"
    external get_cq_entries : t -> U32.t
      = "hemlock__basis__os__c__liburing__io_uring__params__cq_entries"
    external get_flags      : t -> Ioring.Setup.t
      = "hemlock__basis__os__c__liburing__io_uring__params__flags"
    external get_features   : t -> Ioring.Feat.t
      = "hemlock__basis__os__c__liburing__io_uring__params__features"

    external get_sq_off_head         : t -> U32.t
      = "hemlock__basis__os__c__liburing__io_uring__params__sq_off_head"
    external get_sq_off_tail         : t -> U32.t
      = "hemlock__basis__os__c__liburing__io_uring__params__sq_off_tail"
    external get_sq_off_ring_mask    : t -> U32.t
      = "hemlock__basis__os__c__liburing__io_uring__params__sq_off_ring_mask"
    external get_sq_off_ring_entries : t -> U32.t
      = "hemlock__basis__os__c__liburing__io_uring__params__sq_off_ring_entries"
    external get_sq_off_flags        : t -> U32.t
      = "hemlock__basis__os__c__liburing__io_uring__params__sq_off_flags"
    external get_sq_off_dropped      : t -> U32.t
      = "hemlock__basis__os__c__liburing__io_uring__params__sq_off_dropped"
    external get_sq_off_array        : t -> U32.t
      = "hemlock__basis__os__c__liburing__io_uring__params__sq_off_array"
    external get_sq_off_user_addr    : t -> U64.t
      = "hemlock__basis__os__c__liburing__io_uring__params__sq_off_user_addr"

    external get_cq_off_head         : t -> U32.t
      = "hemlock__basis__os__c__liburing__io_uring__params__cq_off_head"
    external get_cq_off_tail         : t -> U32.t
      = "hemlock__basis__os__c__liburing__io_uring__params__cq_off_tail"
    external get_cq_off_ring_mask    : t -> U32.t
      = "hemlock__basis__os__c__liburing__io_uring__params__cq_off_ring_mask"
    external get_cq_off_ring_entries : t -> U32.t
      = "hemlock__basis__os__c__liburing__io_uring__params__cq_off_ring_entries"
    external get_cq_off_overflow     : t -> U32.t
      = "hemlock__basis__os__c__liburing__io_uring__params__cq_off_overflow"
    external get_cq_off_cqes         : t -> U32.t
      = "hemlock__basis__os__c__liburing__io_uring__params__cq_off_cqes"
    external get_cq_off_flags        : t -> U32.t
      = "hemlock__basis__os__c__liburing__io_uring__params__cq_off_flags"
    external get_cq_off_user_addr    : t -> U64.t
      = "hemlock__basis__os__c__liburing__io_uring__params__cq_off_user_addr"
  end

  (*****************************************************************************
   * Syscalls
   *****************************************************************************)

  external setup    : U32.t -> Params.t -> (fd, errno) result
    = "hemlock__basis__os__c__liburing__io_uring__setup"
  external enter    : fd -> U32.t -> U32.t -> Ioring.Enter.t -> (res, errno) result
    = "hemlock__basis__os__c__liburing__io_uring__enter"
  external register : fd -> Ioring.Register.t -> buf option -> nr_args -> (res, errno) result
    = "hemlock__basis__os__c__liburing__io_uring__register"

  (*****************************************************************************
   * Liburing wrapper functions
   *****************************************************************************)

  external queue_init: entries -> Ioring.Setup.t -> (t, errno) result
    = "hemlock__basis__os__c__liburing__io_uring__queue_init"

  external queue_exit: t -> unit
    = "hemlock__basis__os__c__liburing__io_uring__queue_exit"

  external get_sqe: t -> Sqe.t option
    = "hemlock__basis__os__c__liburing__io_uring__get_sqe"

  external submit: t -> (entries, errno) result
    = "hemlock__basis__os__c__liburing__io_uring__submit"

  external submit_and_wait: wait_nr -> t -> (entries, errno) result
    = "hemlock__basis__os__c__liburing__io_uring__submit_and_wait"

  external wait_cqe: t -> (Cqe.t, errno) result
    = "hemlock__basis__os__c__liburing__io_uring__wait_cqe"

  external peek_cqe: t -> (Cqe.t, errno) result
    = "hemlock__basis__os__c__liburing__io_uring__peek_cqe"

  external cqe_seen: Cqe.t -> t -> unit
    = "hemlock__basis__os__c__liburing__io_uring__cqe__seen"

  external sq_ready: t -> entries = "hemlock__basis__os__c__liburing__io_uring__sq_ready"
  external cq_ready: t -> entries = "hemlock__basis__os__c__liburing__io_uring__cq_ready"

end
