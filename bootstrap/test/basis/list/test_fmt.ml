open! Basis.Rudiments
open! Basis
open List

let test () =
  let l = [
    [0; 1];
    [2; 3];
  ] in

  List.fold [false; true] ~init:File.Fmt.stdout ~f:(fun formatter alt ->
    formatter
    |> Fmt.fmt "l = "
    |> fmt ~alt (fmt ~alt ~width:4 Uns.fmt) l
    |> Fmt.fmt "\n"
  )

let _ = test ()
