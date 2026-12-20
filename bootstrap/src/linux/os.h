#pragma once

#define CAML_NAME_SPACE
#include <caml/mlvalues.h>

CAMLprim value hemlock_os_fd_stdin_inner(value a_unit);
CAMLprim value hemlock_os_fd_stdout_inner(value a_unit);
CAMLprim value hemlock_os_fd_stderr_inner(value a_unit);
CAMLprim value hemlock_os_at_fdcwd_inner(value a_unit);
CAMLprim value hemlock_os_mkdirat_inner(value a_dirfd, value a_path, value a_mode);
