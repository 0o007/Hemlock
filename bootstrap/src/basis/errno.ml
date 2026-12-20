open Rudiments

type t =
  | EPERM
  | ENOENT
  | ESRCH
  | EINTR
  | EIO
  | ENXIO
  | E2BIG
  | ENOEXEC
  | EBADF
  | ECHILD
  | EAGAIN
  | ENOMEM
  | EACCES
  | EFAULT
  | ENOTBLK
  | EBUSY
  | EEXIST
  | EXDEV
  | ENODEV
  | ENOTDIR
  | EISDIR
  | EINVAL
  | ENFILE
  | EMFILE
  | ENOTTY
  | ETXTBSY
  | EFBIG
  | ENOSPC
  | ESPIPE
  | EROFS
  | EMLINK
  | EPIPE
  | EDOM
  | ERANGE
  | EDEADLK
  | ENAMETOOLONG
  | ENOLCK
  | ENOSYS
  | ENOTEMPTY
  | ELOOP
  | ENOMSG
  | EIDRM
  | ECHRNG
  | EL2NSYNC
  | EL3HLT
  | EL3RST
  | ELNRNG
  | EUNATCH
  | ENOCSI
  | EL2HLT
  | EBADE
  | EBADR
  | EXFULL
  | ENOANO
  | EBADRQC
  | EBADSLT
  | EBFONT
  | ENOSTR
  | ENODATA
  | ETIME
  | ENOSR
  | ENONET
  | ENOPKG
  | EREMOTE
  | ENOLINK
  | EADV
  | ESRMNT
  | ECOMM
  | EPROTO
  | EMULTIHOP
  | EDOTDOT
  | EBADMSG
  | EOVERFLOW
  | ENOTUNIQ
  | EBADFD
  | EREMCHG
  | ELIBACC
  | ELIBBAD
  | ELIBSCN
  | ELIBMAX
  | ELIBEXEC
  | EILSEQ
  | ERESTART
  | ESTRPIPE
  | EUSERS
  | ENOTSOCK
  | EDESTADDRREQ
  | EMSGSIZE
  | EPROTOTYPE
  | ENOPROTOOPT
  | EPROTONOSUPPORT
  | ESOCKTNOSUPPORT
  | EOPNOTSUPP
  | EPFNOSUPPORT
  | EAFNOSUPPORT
  | EADDRINUSE
  | EADDRNOTAVAIL
  | ENETDOWN
  | ENETUNREACH
  | ENETRESET
  | ECONNABORTED
  | ECONNRESET
  | ENOBUFS
  | EISCONN
  | ENOTCONN
  | ESHUTDOWN
  | ETOOMANYREFS
  | ETIMEDOUT
  | ECONNREFUSED
  | EHOSTDOWN
  | EHOSTUNREACH
  | EALREADY
  | EINPROGRESS
  | ESTALE
  | EUCLEAN
  | ENOTNAM
  | ENAVAIL
  | EISNAM
  | EREMOTEIO
  | EDQUOT
  | ENOMEDIUM
  | EMEDIUMTYPE
  | ECANCELED
  | ENOKEY
  | EKEYEXPIRED
  | EKEYREVOKED
  | EKEYREJECTED
  | EOWNERDEAD
  | ENOTRECOVERABLE
  | ERFKILL
  | EHWPOISON

external to_string_get_length: t -> uns = "hm_basis_errno_to_string_get_length"

external to_string_inner: uns -> Stdlib.Bytes.t -> t -> unit = "hm_basis_errno_to_string_inner"

let of_uns = function
  | 1 -> Some EPERM
  | 2 -> Some ENOENT
  | 3 -> Some ESRCH
  | 4 -> Some EINTR
  | 5 -> Some EIO
  | 6 -> Some ENXIO
  | 7 -> Some E2BIG
  | 8 -> Some ENOEXEC
  | 9 -> Some EBADF
  | 10 -> Some ECHILD
  | 11 -> Some EAGAIN
  | 12 -> Some ENOMEM
  | 13 -> Some EACCES
  | 14 -> Some EFAULT
  | 15 -> Some ENOTBLK
  | 16 -> Some EBUSY
  | 17 -> Some EEXIST
  | 18 -> Some EXDEV
  | 19 -> Some ENODEV
  | 20 -> Some ENOTDIR
  | 21 -> Some EISDIR
  | 22 -> Some EINVAL
  | 23 -> Some ENFILE
  | 24 -> Some EMFILE
  | 25 -> Some ENOTTY
  | 26 -> Some ETXTBSY
  | 27 -> Some EFBIG
  | 28 -> Some ENOSPC
  | 29 -> Some ESPIPE
  | 30 -> Some EROFS
  | 31 -> Some EMLINK
  | 32 -> Some EPIPE
  | 33 -> Some EDOM
  | 34 -> Some ERANGE
  | 35 -> Some EDEADLK
  | 36 -> Some ENAMETOOLONG
  | 37 -> Some ENOLCK
  | 38 -> Some ENOSYS
  | 39 -> Some ENOTEMPTY
  | 40 -> Some ELOOP
  | 42 -> Some ENOMSG
  | 43 -> Some EIDRM
  | 44 -> Some ECHRNG
  | 45 -> Some EL2NSYNC
  | 46 -> Some EL3HLT
  | 47 -> Some EL3RST
  | 48 -> Some ELNRNG
  | 49 -> Some EUNATCH
  | 50 -> Some ENOCSI
  | 51 -> Some EL2HLT
  | 52 -> Some EBADE
  | 53 -> Some EBADR
  | 54 -> Some EXFULL
  | 55 -> Some ENOANO
  | 56 -> Some EBADRQC
  | 57 -> Some EBADSLT
  | 59 -> Some EBFONT
  | 60 -> Some ENOSTR
  | 61 -> Some ENODATA
  | 62 -> Some ETIME
  | 63 -> Some ENOSR
  | 64 -> Some ENONET
  | 65 -> Some ENOPKG
  | 66 -> Some EREMOTE
  | 67 -> Some ENOLINK
  | 68 -> Some EADV
  | 69 -> Some ESRMNT
  | 70 -> Some ECOMM
  | 71 -> Some EPROTO
  | 72 -> Some EMULTIHOP
  | 73 -> Some EDOTDOT
  | 74 -> Some EBADMSG
  | 75 -> Some EOVERFLOW
  | 76 -> Some ENOTUNIQ
  | 77 -> Some EBADFD
  | 78 -> Some EREMCHG
  | 79 -> Some ELIBACC
  | 80 -> Some ELIBBAD
  | 81 -> Some ELIBSCN
  | 82 -> Some ELIBMAX
  | 83 -> Some ELIBEXEC
  | 84 -> Some EILSEQ
  | 85 -> Some ERESTART
  | 86 -> Some ESTRPIPE
  | 87 -> Some EUSERS
  | 88 -> Some ENOTSOCK
  | 89 -> Some EDESTADDRREQ
  | 90 -> Some EMSGSIZE
  | 91 -> Some EPROTOTYPE
  | 92 -> Some ENOPROTOOPT
  | 93 -> Some EPROTONOSUPPORT
  | 94 -> Some ESOCKTNOSUPPORT
  | 95 -> Some EOPNOTSUPP
  | 96 -> Some EPFNOSUPPORT
  | 97 -> Some EAFNOSUPPORT
  | 98 -> Some EADDRINUSE
  | 99 -> Some EADDRNOTAVAIL
  | 100 -> Some ENETDOWN
  | 101 -> Some ENETUNREACH
  | 102 -> Some ENETRESET
  | 103 -> Some ECONNABORTED
  | 104 -> Some ECONNRESET
  | 105 -> Some ENOBUFS
  | 106 -> Some EISCONN
  | 107 -> Some ENOTCONN
  | 108 -> Some ESHUTDOWN
  | 109 -> Some ETOOMANYREFS
  | 110 -> Some ETIMEDOUT
  | 111 -> Some ECONNREFUSED
  | 112 -> Some EHOSTDOWN
  | 113 -> Some EHOSTUNREACH
  | 114 -> Some EALREADY
  | 115 -> Some EINPROGRESS
  | 116 -> Some ESTALE
  | 117 -> Some EUCLEAN
  | 118 -> Some ENOTNAM
  | 119 -> Some ENAVAIL
  | 120 -> Some EISNAM
  | 121 -> Some EREMOTEIO
  | 122 -> Some EDQUOT
  | 123 -> Some ENOMEDIUM
  | 124 -> Some EMEDIUMTYPE
  | 125 -> Some ECANCELED
  | 126 -> Some ENOKEY
  | 127 -> Some EKEYEXPIRED
  | 128 -> Some EKEYREVOKED
  | 129 -> Some EKEYREJECTED
  | 130 -> Some EOWNERDEAD
  | 131 -> Some ENOTRECOVERABLE
  | 132 -> Some ERFKILL
  | 133 -> Some EHWPOISON
  | _ -> None

let of_uns_hlt u =
  match of_uns u with
  | None -> halt "Invalid errno encoding"
  | Some t -> t

let to_uns = function
  | EPERM -> 1
  | ENOENT -> 2
  | ESRCH -> 3
  | EINTR -> 4
  | EIO -> 5
  | ENXIO -> 6
  | E2BIG -> 7
  | ENOEXEC -> 8
  | EBADF -> 9
  | ECHILD -> 10
  | EAGAIN -> 11
  | ENOMEM -> 12
  | EACCES -> 13
  | EFAULT -> 14
  | ENOTBLK -> 15
  | EBUSY -> 16
  | EEXIST -> 17
  | EXDEV -> 18
  | ENODEV -> 19
  | ENOTDIR -> 20
  | EISDIR -> 21
  | EINVAL -> 22
  | ENFILE -> 23
  | EMFILE -> 24
  | ENOTTY -> 25
  | ETXTBSY -> 26
  | EFBIG -> 27
  | ENOSPC -> 28
  | ESPIPE -> 29
  | EROFS -> 30
  | EMLINK -> 31
  | EPIPE -> 32
  | EDOM -> 33
  | ERANGE -> 34
  | EDEADLK -> 35
  | ENAMETOOLONG -> 36
  | ENOLCK -> 37
  | ENOSYS -> 38
  | ENOTEMPTY -> 39
  | ELOOP -> 40
  | ENOMSG -> 42
  | EIDRM -> 43
  | ECHRNG -> 44
  | EL2NSYNC -> 45
  | EL3HLT -> 46
  | EL3RST -> 47
  | ELNRNG -> 48
  | EUNATCH -> 49
  | ENOCSI -> 50
  | EL2HLT -> 51
  | EBADE -> 52
  | EBADR -> 53
  | EXFULL -> 54
  | ENOANO -> 55
  | EBADRQC -> 56
  | EBADSLT -> 57
  | EBFONT -> 59
  | ENOSTR -> 60
  | ENODATA -> 61
  | ETIME -> 62
  | ENOSR -> 63
  | ENONET -> 64
  | ENOPKG -> 65
  | EREMOTE -> 66
  | ENOLINK -> 67
  | EADV -> 68
  | ESRMNT -> 69
  | ECOMM -> 70
  | EPROTO -> 71
  | EMULTIHOP -> 72
  | EDOTDOT -> 73
  | EBADMSG -> 74
  | EOVERFLOW -> 75
  | ENOTUNIQ -> 76
  | EBADFD -> 77
  | EREMCHG -> 78
  | ELIBACC -> 79
  | ELIBBAD -> 80
  | ELIBSCN -> 81
  | ELIBMAX -> 82
  | ELIBEXEC -> 83
  | EILSEQ -> 84
  | ERESTART -> 85
  | ESTRPIPE -> 86
  | EUSERS -> 87
  | ENOTSOCK -> 88
  | EDESTADDRREQ -> 89
  | EMSGSIZE -> 90
  | EPROTOTYPE -> 91
  | ENOPROTOOPT -> 92
  | EPROTONOSUPPORT -> 93
  | ESOCKTNOSUPPORT -> 94
  | EOPNOTSUPP -> 95
  | EPFNOSUPPORT -> 96
  | EAFNOSUPPORT -> 97
  | EADDRINUSE -> 98
  | EADDRNOTAVAIL -> 99
  | ENETDOWN -> 100
  | ENETUNREACH -> 101
  | ENETRESET -> 102
  | ECONNABORTED -> 103
  | ECONNRESET -> 104
  | ENOBUFS -> 105
  | EISCONN -> 106
  | ENOTCONN -> 107
  | ESHUTDOWN -> 108
  | ETOOMANYREFS -> 109
  | ETIMEDOUT -> 110
  | ECONNREFUSED -> 111
  | EHOSTDOWN -> 112
  | EHOSTUNREACH -> 113
  | EALREADY -> 114
  | EINPROGRESS -> 115
  | ESTALE -> 116
  | EUCLEAN -> 117
  | ENOTNAM -> 118
  | ENAVAIL -> 119
  | EISNAM -> 120
  | EREMOTEIO -> 121
  | EDQUOT -> 122
  | ENOMEDIUM -> 123
  | EMEDIUMTYPE -> 124
  | ECANCELED -> 125
  | ENOKEY -> 126
  | EKEYEXPIRED -> 127
  | EKEYREVOKED -> 128
  | EKEYREJECTED -> 129
  | EOWNERDEAD -> 130
  | ENOTRECOVERABLE -> 131
  | ERFKILL -> 132
  | EHWPOISON -> 133

let to_string t =
  let n = to_string_get_length t in
  let bytes = Stdlib.Bytes.create (Int64.to_int n) in
  let () = to_string_inner n bytes t in
  Stdlib.Bytes.to_string bytes

let pp t formatter =
  formatter |> Fmt.fmt (match t with
    | EPERM -> "EPERM"
    | ENOENT -> "ENOENT"
    | ESRCH -> "ESRCH"
    | EINTR -> "EINTR"
    | EIO -> "EIO"
    | ENXIO -> "ENXIO"
    | E2BIG -> "E2BIG"
    | ENOEXEC -> "ENOEXEC"
    | EBADF -> "EBADF"
    | ECHILD -> "ECHILD"
    | EAGAIN -> "EAGAIN"
    | ENOMEM -> "ENOMEM"
    | EACCES -> "EACCES"
    | EFAULT -> "EFAULT"
    | ENOTBLK -> "ENOTBLK"
    | EBUSY -> "EBUSY"
    | EEXIST -> "EEXIST"
    | EXDEV -> "EXDEV"
    | ENODEV -> "ENODEV"
    | ENOTDIR -> "ENOTDIR"
    | EISDIR -> "EISDIR"
    | EINVAL -> "EINVAL"
    | ENFILE -> "ENFILE"
    | EMFILE -> "EMFILE"
    | ENOTTY -> "ENOTTY"
    | ETXTBSY -> "ETXTBSY"
    | EFBIG -> "EFBIG"
    | ENOSPC -> "ENOSPC"
    | ESPIPE -> "ESPIPE"
    | EROFS -> "EROFS"
    | EMLINK -> "EMLINK"
    | EPIPE -> "EPIPE"
    | EDOM -> "EDOM"
    | ERANGE -> "ERANGE"
    | EDEADLK -> "EDEADLK"
    | ENAMETOOLONG -> "ENAMETOOLONG"
    | ENOLCK -> "ENOLCK"
    | ENOSYS -> "ENOSYS"
    | ENOTEMPTY -> "ENOTEMPTY"
    | ELOOP -> "ELOOP"
    | ENOMSG -> "ENOMSG"
    | EIDRM -> "EIDRM"
    | ECHRNG -> "ECHRNG"
    | EL2NSYNC -> "EL2NSYNC"
    | EL3HLT -> "EL3HLT"
    | EL3RST -> "EL3RST"
    | ELNRNG -> "ELNRNG"
    | EUNATCH -> "EUNATCH"
    | ENOCSI -> "ENOCSI"
    | EL2HLT -> "EL2HLT"
    | EBADE -> "EBADE"
    | EBADR -> "EBADR"
    | EXFULL -> "EXFULL"
    | ENOANO -> "ENOANO"
    | EBADRQC -> "EBADRQC"
    | EBADSLT -> "EBADSLT"
    | EBFONT -> "EBFONT"
    | ENOSTR -> "ENOSTR"
    | ENODATA -> "ENODATA"
    | ETIME -> "ETIME"
    | ENOSR -> "ENOSR"
    | ENONET -> "ENONET"
    | ENOPKG -> "ENOPKG"
    | EREMOTE -> "EREMOTE"
    | ENOLINK -> "ENOLINK"
    | EADV -> "EADV"
    | ESRMNT -> "ESRMNT"
    | ECOMM -> "ECOMM"
    | EPROTO -> "EPROTO"
    | EMULTIHOP -> "EMULTIHOP"
    | EDOTDOT -> "EDOTDOT"
    | EBADMSG -> "EBADMSG"
    | EOVERFLOW -> "EOVERFLOW"
    | ENOTUNIQ -> "ENOTUNIQ"
    | EBADFD -> "EBADFD"
    | EREMCHG -> "EREMCHG"
    | ELIBACC -> "ELIBACC"
    | ELIBBAD -> "ELIBBAD"
    | ELIBSCN -> "ELIBSCN"
    | ELIBMAX -> "ELIBMAX"
    | ELIBEXEC -> "ELIBEXEC"
    | EILSEQ -> "EILSEQ"
    | ERESTART -> "ERESTART"
    | ESTRPIPE -> "ESTRPIPE"
    | EUSERS -> "EUSERS"
    | ENOTSOCK -> "ENOTSOCK"
    | EDESTADDRREQ -> "EDESTADDRREQ"
    | EMSGSIZE -> "EMSGSIZE"
    | EPROTOTYPE -> "EPROTOTYPE"
    | ENOPROTOOPT -> "ENOPROTOOPT"
    | EPROTONOSUPPORT -> "EPROTONOSUPPORT"
    | ESOCKTNOSUPPORT -> "ESOCKTNOSUPPORT"
    | EOPNOTSUPP -> "EOPNOTSUPP"
    | EPFNOSUPPORT -> "EPFNOSUPPORT"
    | EAFNOSUPPORT -> "EAFNOSUPPORT"
    | EADDRINUSE -> "EADDRINUSE"
    | EADDRNOTAVAIL -> "EADDRNOTAVAIL"
    | ENETDOWN -> "ENETDOWN"
    | ENETUNREACH -> "ENETUNREACH"
    | ENETRESET -> "ENETRESET"
    | ECONNABORTED -> "ECONNABORTED"
    | ECONNRESET -> "ECONNRESET"
    | ENOBUFS -> "ENOBUFS"
    | EISCONN -> "EISCONN"
    | ENOTCONN -> "ENOTCONN"
    | ESHUTDOWN -> "ESHUTDOWN"
    | ETOOMANYREFS -> "ETOOMANYREFS"
    | ETIMEDOUT -> "ETIMEDOUT"
    | ECONNREFUSED -> "ECONNREFUSED"
    | EHOSTDOWN -> "EHOSTDOWN"
    | EHOSTUNREACH -> "EHOSTUNREACH"
    | EALREADY -> "EALREADY"
    | EINPROGRESS -> "EINPROGRESS"
    | ESTALE -> "ESTALE"
    | EUCLEAN -> "EUCLEAN"
    | ENOTNAM -> "ENOTNAM"
    | ENAVAIL -> "ENAVAIL"
    | EISNAM -> "EISNAM"
    | EREMOTEIO -> "EREMOTEIO"
    | EDQUOT -> "EDQUOT"
    | ENOMEDIUM -> "ENOMEDIUM"
    | EMEDIUMTYPE -> "EMEDIUMTYPE"
    | ECANCELED -> "ECANCELED"
    | ENOKEY -> "ENOKEY"
    | EKEYEXPIRED -> "EKEYEXPIRED"
    | EKEYREVOKED -> "EKEYREVOKED"
    | EKEYREJECTED -> "EKEYREJECTED"
    | EOWNERDEAD -> "EOWNERDEAD"
    | ENOTRECOVERABLE -> "ENOTRECOVERABLE"
    | ERFKILL -> "ERFKILL"
    | EHWPOISON -> "EHWPOISON"
  )
