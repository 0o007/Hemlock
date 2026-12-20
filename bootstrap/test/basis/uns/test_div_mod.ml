open! Basis.Rudiments
open! Basis
open Uns

let pp_t t formatter =
  fmt ~alt:true ~zpad:true ~width:16 ~radix:Radix.Hex t formatter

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
    (0x7fff_ffff_ffff_ffff, 2);
    (0x7fff_ffff_ffff_ffff, 0x4000_0000_0000_0000);
    (0x4000_0000_0000_0001, 3);
    (0x4000_0000_0000_0000, 0x7fff_ffff_ffff_ffff);
    (5, 0x7fff_ffff_ffff_ffff);
  ]

let _ = test ()
