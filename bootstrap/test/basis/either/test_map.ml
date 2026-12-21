open! Basis.Rudiments
open! Basis
open Either

let test () =
  let rec fn = function
    | [] -> ()
    | either :: eithers' -> begin
        File.Fmt.stdout
        |> Fmt.fmt "map "
        |> (pp Uns.pp Uns.pp) either
        |> Fmt.fmt " -> "
        |> (pp Uns.pp Uns.pp) (map ~first:(fun x -> x + 2) ~second:(fun x -> x + 4) either)
        |> Fmt.fmt "\n"
        |> ignore;
        fn eithers'
      end
  in
  let eithers = [
    First 1;
    Second 2;
  ] in
  fn eithers

let _ = test ()
