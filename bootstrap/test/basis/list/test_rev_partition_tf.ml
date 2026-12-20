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
  ] in
  iter lists ~f:(fun l ->
    let even x = (x % 2 = 0) in
    let l_true, l_false = partition_tf l ~f:even in
    let rl_true, rl_false = rev_partition_tf l ~f:even in
    File.Fmt.stdout
    |> Fmt.fmt "[rev_]partition_tf "
    |> (pp Uns.pp) l
    |> Fmt.fmt " ~f:even -> "
    |> (pp Uns.pp) l_true
    |> Fmt.fmt " "
    |> (pp Uns.pp) l_false
    |> Fmt.fmt " / "
    |> (pp Uns.pp) rl_true
    |> Fmt.fmt " "
    |> (pp Uns.pp) rl_false
    |> Fmt.fmt "\n"
    |> ignore
  )

let _ = test ()
