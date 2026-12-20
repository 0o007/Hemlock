open! Basis.Rudiments
open! Basis
open Array

let test () =
  let a = [|
    [|0; 1|];
    [|2; 3|];
  |] in

  List.fold [false; true] ~init:File.Fmt.stdout ~f:(fun formatter alt ->
    formatter
    |> Fmt.fmt "a = "
    |> fmt ~alt (fmt ~alt ~width:4 Uns.fmt) a
    |> Fmt.fmt "\n"
  )

let _ = test ()
