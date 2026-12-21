open! Basis.Rudiments
open! Basis
open List

let test () =
  let list_pairs = [
    ([], []);
    ([0; 1], []);
    ([0], [1]);
    ([], [0; 1]);

    ([0; 1; 2], []);
    ([0; 1], [2]);
    ([0], [1; 2]);
    ([], [1; 2; 3]);

    ([0; 1; 2; 3], []);
    ([0; 1; 2], [3]);
    ([0; 1], [2; 3]);
    ([0], [1; 2; 3]);
    ([], [0; 1; 2; 3])
  ] in
  iter list_pairs ~f:(fun (a, b) ->
    File.Fmt.stdout
    |> Fmt.fmt "rev_map_concat "
    |> (pp Uns.pp) a
    |> Fmt.fmt " "
    |> (pp Uns.pp) b
    |> Fmt.fmt " -> "
    |> (pp Uns.pp) (rev_map_concat a b ~f:(fun elm -> elm + 10))
    |> Fmt.fmt "\n"
    |> ignore
  )

let _ = test ()
