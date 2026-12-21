open! Basis.Rudiments
open! Basis
open List

let test () =
  let lists = [
    [];
    [0];
    [0; 1];
    [0; 1; 2];
    [0; 1; 2; 3];
    [0; 1; 2; 3; 4]
  ] in
  iter lists ~f:(fun l ->
    File.Fmt.stdout
    |> Fmt.fmt "reduce "
    |> (pp Uns.pp) l
    |> Fmt.fmt " -> "
    |> Option.fmt Uns.pp (reduce l ~f:(fun a b -> a + b))
    |> Fmt.fmt "\n"
    |> ignore
  )

let _ = test ()
