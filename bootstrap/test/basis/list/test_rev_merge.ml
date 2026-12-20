open! Basis.Rudiments
open! Basis
open List

let test () =
  let pp_pair (a, b) formatter = begin
    formatter
    |> Fmt.fmt "("
    |> Uns.pp a
    |> Fmt.fmt ", "
    |> Uns.pp b
    |> Fmt.fmt ")"
  end in
  let pair_list_pairs = [
    ([], []);
    ([(0, 0)], []);
    ([], [(0, 0)]);

    ([(0, 0)], [(0, 1)]);
    ([(0, 0)], [(1, 1)]);
    ([(1, 0)], [(1, 1)]);

    ([(0, 0); (1, 1)], [(0, 2); (1, 3)]);
    ([(0, 0); (1, 1); (2, 2); (3, 3)], [(1, 4)]);
    ([(0, 0)], [(0, 1); (1, 2); (2, 3)]);
  ] in
  iter pair_list_pairs ~f:(fun (a, b) ->
    let cmp (a, _) (b, _) = Uns.cmp a b in
    assert (is_sorted a ~cmp);
    assert (is_sorted b ~cmp);
    File.Fmt.stdout
    |> Fmt.fmt "[rev_]merge "
    |> (pp pp_pair) a
    |> Fmt.fmt " "
    |> (pp pp_pair) b
    |> Fmt.fmt " -> "
    |> (pp pp_pair) (merge a b ~cmp)
    |> Fmt.fmt " / "
    |> (pp pp_pair) (rev_merge a b ~cmp)
    |> Fmt.fmt "\n"
    |> ignore
  )

let _ = test ()
