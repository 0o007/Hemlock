open! Basis.Rudiments
open! Basis
open MapTest
open Map

let test () =
  let test ks = begin
    let map = of_klist ks in
    let a_map, b_map = partition_map map ~f:(fun (k, v) ->
      match k % 2 = 0 with
      | true -> First (v |> Bitset.to_nat |> Nat.to_string)
      | false -> Second (v |> Bitset.to_nat)
    ) in
    let a_kvs = to_alist a_map in
    let b_kvs = to_alist b_map in
    File.Fmt.stdout
    |> (List.pp Uns.pp) ks
    |> Fmt.fmt " -> "
    |> (List.pp (pp_kv String.pp)) a_kvs
    |> Fmt.fmt " / "
    |> (List.pp (pp_kv (Nat.fmt ~alt:true ~radix:Hex))) b_kvs
    |> Fmt.fmt "\n"
    |> ignore
  end in
  Range.Uns.iter (0 =:< 7) ~f:(fun n ->
    let ks = Array.(to_list (init (0 =:< n) ~f:(fun i -> i))) in
    test ks
  )

let _ = test ()
