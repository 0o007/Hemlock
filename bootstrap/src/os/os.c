#include <errno.h>
#include <fcntl.h>
#include <sys/stat.h>
#include <unistd.h>

#define CAML_NAME_SPACE
#include <caml/mlvalues.h>

#include "os.h"

CAMLprim value
hemlock_os_fd_stdin_inner(value a_unit) {
    (void)a_unit;
    return Val_int(STDIN_FILENO);
}

CAMLprim value
hemlock_os_fd_stdout_inner(value a_unit) {
    (void)a_unit;
    return Val_int(STDOUT_FILENO);
}

CAMLprim value
hemlock_os_fd_stderr_inner(value a_unit) {
    (void)a_unit;
    return Val_int(STDERR_FILENO);
}

CAMLprim value
hemlock_os_at_fdcwd_inner(value a_unit) {
    (void)a_unit;
    return Val_int(AT_FDCWD);
}

// hemlock_os_mkdirat_inner: dirfd:int -> path:string -> mode:int -> int
// Returns 0 on success, positive errno on error.
CAMLprim value
hemlock_os_mkdirat_inner(value a_dirfd, value a_path, value a_mode) {
    int dirfd = Int_val(a_dirfd);
    const char *pathname = String_val(a_path);
    mode_t mode = (mode_t)Int_val(a_mode);

    int result = mkdirat(dirfd, pathname, mode);
    if (result == -1) {
        return Val_int(errno);
    }
    return Val_int(0);
}
