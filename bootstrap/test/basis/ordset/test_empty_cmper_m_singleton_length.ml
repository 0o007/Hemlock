open! Basis.Rudiments
open! Basis
open Ordset

let test () =
  let e = empty (module Uns) in
  assert (length e = 0);
  File.Fmt.stdout
  |> fmt e
  |> Fmt.fmt "\n"
  |> ignore;

  let s = singleton (cmper_m e) 0 in
  assert (length s = 1);
  File.Fmt.stdout
  |> fmt s
  |> Fmt.fmt "\n"
  |> ignore

let _ = test ()
