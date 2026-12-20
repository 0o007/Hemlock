open! Basis.Rudiments
open! Basis
open Bitset

let test () =
  File.Fmt.stdout
  |> fmt (of_list [0; 0])
  |> Fmt.fmt "\n"
  |> ignore

let _ = test ()
