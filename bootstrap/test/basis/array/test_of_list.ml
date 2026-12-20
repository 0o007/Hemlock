open! Basis.Rudiments
open! Basis
open Array

let test () =
  let test list = begin
    File.Fmt.stdout
    |> Fmt.fmt "of_list[_rev] "
    |> (List.pp Uns.pp) list
    |> Fmt.fmt " -> "
    |> (pp Uns.pp) (of_list list)
    |> Fmt.fmt " / "
    |> (pp Uns.pp) (of_list_rev list)
    |> Fmt.fmt "\n"
    |> ignore
  end in
  let lists = [
    [];
    [0];
    [0; 1];
    [0; 1; 2];
    [0; 1; 2; 3];
  ] in
  List.iter lists ~f:test

let _ = test ()
