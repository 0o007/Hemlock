open! Basis.Rudiments
open! Basis
open MapTest
open Map

let test () =
  let test ks0 ks1 = begin
    let map0 = of_klist ks0 in
    let map1 = of_klist ks1 in
    let pairs = fold2 ~init:[] ~f:(fun accum kv0_opt kv1_opt ->
      (kv0_opt, kv1_opt) :: accum
    ) map0 map1 in
    File.Fmt.stdout
    |> Fmt.fmt "fold2 "
    |> (List.pp Uns.pp) ks0
    |> Fmt.fmt " "
    |> (List.pp Uns.pp) ks1
    |> Fmt.fmt " -> "
    |> (List.pp pp_kv_opt_pair) pairs
    |> Fmt.fmt "\n"
    |> ignore
  end in
  let test_lists = [
    [];
    [0];
    [0; 1];
    [0; 1; 2];
    [0; 1; 66];
    [0; 1; 66; 91];
    [42; 420];
    [42; 420; 421];
    [42; 420; 4200];
  ] in
  List.iteri test_lists ~f:(fun i ks0 ->
    List.iteri test_lists ~f:(fun j ks1 ->
      if i <= j then test ks0 ks1
    )
  )

let _ = test ()
