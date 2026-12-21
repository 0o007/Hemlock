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
  let pair_lists = [
    [];
    [(0, 0)];
    [(0, 0); (1, 1)];

    [(0, 0); (0, 1); (1, 2)];
    [(0, 0); (1, 1); (0, 2)];
    [(1, 0); (0, 1); (0, 2)];
    [(0, 0); (1, 1); (1, 2); (2, 3)];
  ] in
  iter pair_lists ~f:(fun pl ->
    let cmp (a, _) (b, _) = Uns.cmp a b in
    File.Fmt.stdout
    |> Fmt.fmt "[rev_]dedup "
    |> (pp pp_pair) pl
    |> Fmt.fmt " -> "
    |> (pp pp_pair) (dedup pl ~cmp)
    |> Fmt.fmt " / "
    |> (pp pp_pair) (rev_dedup pl ~cmp)
    |> Fmt.fmt "\n"
    |> ignore
  )

let _ = test ()
