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
  iter list_pairs ~f:(fun (a, b) ->
    let f i accum a_elm b_elm = begin
      let len = length a in
      let limit = len - 2 in
      ((i + a_elm + b_elm) :: accum), (i = limit)
    end in
    File.Fmt.stdout
    |> Fmt.fmt "foldi2_until "
    |> (pp Uns.pp) a
    |> Fmt.fmt " "
    |> (pp Uns.pp) b
    |> Fmt.fmt " -> "
    |> (pp Uns.pp) (foldi2_until a b ~init:[] ~f)
    |> Fmt.fmt "\n"
    |> ignore
  )

let _ = test ()
