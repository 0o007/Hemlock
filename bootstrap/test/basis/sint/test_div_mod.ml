open! Basis.Rudiments
open! Basis
open Sint

let pp_t = pp

let test () =
  List.iter ~f:(fun (x, y) ->
    File.Fmt.stdout
    |> pp_t x
    |> Fmt.fmt " / "
    |> pp_t y
    |> Fmt.fmt " -> "
    |> pp_t (x / y)
    |> Fmt.fmt ", "
    |> pp_t x
    |> Fmt.fmt " % "
    |> pp_t y
    |> Fmt.fmt " -> "
    |> pp_t (x % y)
    |> Fmt.fmt "\n"
    |> ignore
  ) [
    (7, 2);
    (-7, 2);
    (7, -2);
    (-7, -2);
    (min_value, 2);
    (max_value, -2);
  ]

let _ = test ()
