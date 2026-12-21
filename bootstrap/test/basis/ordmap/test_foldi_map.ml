open! Basis.Rudiments
open! Basis
open! OrdmapTest
open Ordmap

let test () =
  let test arr = begin
    let ordmap = of_karray arr in
    let sum, ordmap' = foldi_map ordmap ~init:0 ~f:(fun i accum (_k, v) ->
      (accum + (vsum v)),
      String.Fmt.empty |> Uns.pp i |> Fmt.fmt ":" |> Bitset.pp v |> Fmt.to_string
    ) in
    let arr' = to_array ordmap' in
    File.Fmt.stdout
    |> (Array.pp Uns.pp) arr
    |> Fmt.fmt " -> "
    |> Uns.pp sum
    |> Fmt.fmt ", "
    |> (Array.pp (pp_kv_pair String.pp)) arr'
    |> Fmt.fmt "\n"
    |> ignore
  end in
  Range.Uns.iter (0 =:< 7) ~f:(fun n ->
    let arr = Array.init (0 =:< n) ~f:(fun i -> i) in
    test arr
  )

let _ = test ()
