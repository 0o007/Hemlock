open! Basis.Rudiments
open! Basis
open I64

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
    (7L, 2L);
    (-7L, 2L);
    (7L, -2L);
    (-7L, -2L);
    (min_value, 2L);
    (max_value, -2L);
  ]

let _ = test ()
