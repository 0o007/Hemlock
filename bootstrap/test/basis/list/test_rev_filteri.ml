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
    [0; 1; 2; 3; 4];
  ] in
  iter lists ~f:(fun l ->
    let f i _ = (i % 2 = 0) in
    File.Fmt.stdout
    |> Fmt.fmt "[rev_]filteri "
    |> (pp Uns.pp) l
    |> Fmt.fmt " -> "
    |> (pp Uns.pp) (filteri l ~f)
    |> Fmt.fmt " / "
    |> (pp Uns.pp) (rev_filteri l ~f)
    |> Fmt.fmt "\n"
    |> ignore
  )

let _ = test ()
