open! Basis.Rudiments
open! Basis
open List

let test () =
  let list_pairs = [
    ([], []);

    ([100], [200]);
    ([100; 110], [200; 210]);
    ([100; 110; 120], [200; 210; 220]);
  ] in
  let f i accum a_elm b_elm = begin
    (i + a_elm + b_elm) :: accum
  end in
  iter list_pairs ~f:(fun (a, b) ->
    File.Fmt.stdout
    |> Fmt.fmt "foldi2 "
    |> (pp Uns.pp) a
    |> Fmt.fmt " "
    |> (pp Uns.pp) b
    |> Fmt.fmt " -> "
    |> (pp Uns.pp) (foldi2 a b ~init:[] ~f)
    |> Fmt.fmt "\n"
    |> ignore
  )

let _ = test ()
