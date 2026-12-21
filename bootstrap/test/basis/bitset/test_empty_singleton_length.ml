open! Basis.Rudiments
open! Basis
open Bitset

let test () =
  let e = empty in
  assert (length e = 0);
  File.Fmt.stdout
  |> fmt e
  |> Fmt.fmt "\n"
  |> ignore;

  let s = singleton 0 in
  assert (length s = 1);
  File.Fmt.stdout
  |> fmt s
  |> Fmt.fmt "\n"
  |> ignore

let _ = test ()
