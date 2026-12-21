open! Basis.Rudiments
open! Basis
open List

let test () =
  let test_cmp_length_with lst limit = begin
    File.Fmt.stdout
    |> Fmt.fmt " (limit="
    |> Uns.pp limit
    |> Fmt.fmt " -> "
    |> Cmp.pp (cmp_length_with lst limit)
    |> Fmt.fmt ")"
    |> ignore
  end in
  let rec test_with_lists lists = begin
    match lists with
    | [] -> ()
    | list :: lists' -> begin
        File.Fmt.stdout
        |> Fmt.fmt "cmp_length_with "
        |> (pp Uns.pp) list
        |> ignore;
        Range.Uns.iter (0 =:< 4) ~f:(fun limit ->
          File.Fmt.stdout
          |> Fmt.fmt (if limit = 0 then ": " else ", ")
          |> ignore;
          test_cmp_length_with list limit;
        );
        File.Fmt.stdout |> Fmt.fmt "\n" |> ignore;
        test_with_lists lists'
      end
  end in
  let lists = [
    [];
    [0];
    [0; 1];
    [0; 1; 2]
  ] in
  test_with_lists lists

let _ = test ()
