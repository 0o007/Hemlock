open! Basis.Rudiments
open! Basis
open Ordset

let test () =
  File.Fmt.stdout
  |> fmt (of_list (module Uns) [0; 0])
  |> Fmt.fmt "\n"
  |> ignore

let _ = test ()
