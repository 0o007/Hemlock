open! Basis.Rudiments
open! Basis
open Bitset

let test () =
  let test_equal ms0 ms1 = begin
    let bitset0 = of_list ms0 in
    let bitset1 = of_list ms1 in
    assert (equal bitset0 bitset1);
    assert (subset bitset0 bitset1);
    assert (subset bitset1 bitset0);
    assert ((length bitset0 = 0) || (not (disjoint bitset0 bitset1)));
    iter2 ~f:(fun a0_opt a1_opt ->
      match a0_opt, a1_opt with
      | Some _, Some _ -> ()
      | None, Some _
      | Some _, None -> begin
          File.Fmt.stdout
          |> Fmt.fmt "Should be equal: "
          |> fmt bitset0
          |> Fmt.fmt " "
          |> fmt bitset1
          |> Fmt.fmt "\n"
          |> ignore;
          assert false;
        end
      | None, None -> not_reached ()
    ) bitset0 bitset1
  end in
  let test_disjoint ms0 ms1 = begin
    let bitset0 = of_list ms0 in
    let bitset1 = of_list ms1 in
    assert (not (equal bitset0 bitset1));
    assert (not (subset bitset0 bitset1));
    assert ((length bitset0 = 0) || (not (subset bitset1 bitset0)));
    assert (disjoint bitset0 bitset1);
    iter2 ~f:(fun a0_opt a1_opt ->
      match a0_opt, a1_opt with
      | Some _, Some _ -> begin
          File.Fmt.stdout
          |> Fmt.fmt "Should be disjoint: "
          |> fmt bitset0
          |> Fmt.fmt " "
          |> fmt bitset1
          |> Fmt.fmt "\n"
          |> ignore;
          assert false;
        end
      | None, Some _
      | Some _, None -> ()
      | None, None -> not_reached ()
    ) bitset0 bitset1
  end in
  let test_lists = [
    [];
    [0];
    [0; 1];
    [0; 1; 2];
    [0; 1; 66];
    [0; 1; 66; 91];
  ] in
  let test_disjoint_list_pairs = [
    ([], [0]);
    ([0], [1]);
    ([0], [1; 2]);
    ([0; 1], [2; 3]);
    ([0; 1], [2; 3; 4]);
    ([0; 1; 2], [3; 4; 5])
  ] in
  List.iter test_lists ~f:(fun ms ->
    test_equal ms ms;
    test_equal ms (List.rev ms);
    test_equal (List.rev ms) ms;
    test_equal (List.rev ms) (List.rev ms);
  );
  List.iter test_disjoint_list_pairs ~f:(fun (ms0, ms1) ->
    test_disjoint ms0 ms1;
    test_disjoint ms0 (List.rev ms1);
    test_disjoint (List.rev ms0) ms1;
    test_disjoint (List.rev ms0) (List.rev ms1);
  );
  (* Overlapping but unequal bitsets are not disjoint, whereas empty bitsets are. *)
  assert (not (disjoint (of_list [0; 1]) (of_list [1; 2])));
  assert (not (disjoint (of_list [0; 66; 91]) (of_list [66; 128])));
  assert (disjoint empty empty);
  assert (disjoint empty (of_list [0]))

let _ = test ()
