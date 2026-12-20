open! Basis.Rudiments
open! Basis
open Set

let test () =
  let rec test ms set = begin
    match ms with
    | [] -> File.Fmt.stdout |> fmt set |> Fmt.fmt "\n" |> ignore
    | m :: ms' -> begin
        assert (not (mem m set));
        let set' = insert m set in
        assert (mem m set');
        assert (subset set' set);
        assert (not (subset set set'));
        test ms' set'
      end
  end in
  let ms = [1; 3; 2; 44; 45; 56; 60; 66; 75; 81; 91] in
  test ms (empty (module Uns))

let _ = test ()
