open! Basis.Rudiments
open! Basis
open! OrdmapTest
open Ordmap

let test () =
  let test arr = begin
    let ordmap = of_karray arr in
    let a_ordmap, b_ordmap = partitioni_map ordmap ~f:(fun i (_, v) ->
      match i % 2 = 0 with
      | true -> First (v |> Bitset.to_nat |> Nat.to_string)
      | false -> Second (v |> Bitset.to_nat)
    ) in
    let a_arr = to_array a_ordmap in
    let b_arr = to_array b_ordmap in
    File.Fmt.stdout
    |> (Array.pp Uns.pp) arr
    |> Fmt.fmt " -> "
    |> (Array.pp (pp_kv_pair String.pp)) a_arr
    |> Fmt.fmt " / "
    |> (Array.pp (pp_kv_pair (Nat.fmt ~alt:true ~radix:Hex))) b_arr
    |> Fmt.fmt "\n"
    |> ignore
  end in
  Range.Uns.iter (0 =:< 7) ~f:(fun n ->
    let arr = Array.init (0 =:< n) ~f:(fun i -> i * 10) in
    test arr
  )

let _ = test ()
