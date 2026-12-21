open! Basis.Rudiments
open! Basis
open! OrdmapTest
open Ordmap

let test () =
  let test arr = begin
    let ordmap = of_karray arr in
    let t_ordmap, f_ordmap = partitioni_tf ordmap ~f:(fun i _kv -> i % 2 = 0) in
    let t_arr = to_array t_ordmap in
    let f_arr = to_array f_ordmap in
    File.Fmt.stdout
    |> (Array.pp Uns.pp) arr
    |> Fmt.fmt " -> "
    |> (Array.pp (pp_kv_pair Bitset.pp)) t_arr
    |> Fmt.fmt " / "
    |> (Array.pp (pp_kv_pair Bitset.pp)) f_arr
    |> Fmt.fmt "\n"
    |> ignore
  end in
  Range.Uns.iter (0 =:< 7) ~f:(fun n ->
    let arr = Array.init (0 =:< n) ~f:(fun i -> i * 10) in
    test arr
  )

let _ = test ()
