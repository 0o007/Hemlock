open! Basis.Rudiments
open! Basis
open Ordset

let test () =
  let test arr = begin
    let ordset = of_array (module Uns) arr in
    let ordset' = filter ordset ~f:(fun mem -> mem % 2 = 0) in
    File.Fmt.stdout
    |> fmt ordset
    |> Fmt.fmt " -> "
    |> fmt ordset'
    |> Fmt.fmt "\n"
    |> ignore
  end in
  Range.Uns.iter (0 =:< 7) ~f:(fun n ->
    let arr = Array.init (0 =:< n) ~f:(fun i -> i) in
    test arr
  )

let _ = test ()
