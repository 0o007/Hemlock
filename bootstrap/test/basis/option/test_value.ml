open! Basis.Rudiments
open! Basis
open Option

let test () =
  List.iter [Some 42; None] ~f:(fun o ->
    File.Fmt.stdout
    |> Fmt.fmt "value "
    |> (pp Uns.pp) o
    |> Fmt.fmt " -> "
    |> Uns.pp (value ~default:13 o)
    |> Fmt.fmt "\n"
    |> ignore
  )

let _ = test ()
