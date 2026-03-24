open Hemlock_os

let () =
  let content = Bytes.of_string "hello, world\n" in
  let fd = Openat.complete_hlt (Openat.submit_hlt ~flags:Openat.Flag.W "file") in
  let _ = Write.complete_hlt (Write.submit_hlt content fd) in
  let _ = Close.complete_hlt (Close.submit_hlt fd) in
  let fd = Openat.complete_hlt (Openat.submit_hlt ~flags:Openat.Flag.R_O "file") in
  let buf, n = Read.complete_hlt (Read.submit_hlt fd) in
  let _ = Close.complete_hlt (Close.submit_hlt fd) in
  let _ = Write.complete_hlt (Write.submit_hlt (Bytes.sub buf 0 n) Fd.stdout) in
  ()
