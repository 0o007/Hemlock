open! Basis.Rudiments
open! Basis
open Array

let test () =
  let print_uns_arrays arr0 arr1 = begin
    File.Fmt.stdout
    |> Fmt.fmt "[|"
    |> ignore;
    iteri2 arr0 arr1 ~f:(fun i elm0 elm1 ->
      File.Fmt.stdout
      |> Fmt.fmt (if i > 0 then "; " else "")
      |> Fmt.fmt "("
      |> Uns.pp elm0
      |> Fmt.fmt ", "
      |> Uns.pp elm1
      |> Fmt.fmt ")"
      |> ignore
    );
    File.Fmt.stdout
    |> Fmt.fmt "|]"
    |> ignore
  end in
  let test_iter2 arr0 arr1 = begin
    print_uns_arrays arr0 arr1;
    File.Fmt.stdout
    |> Fmt.fmt "\n"
    |> ignore
  end in
  test_iter2 [||] [||];
  test_iter2 [|0|] [|1|];
  test_iter2 [|0; 1|] [|2; 3|];
  test_iter2 [|0; 1; 2|] [|3; 4; 5|]

let _ = test ()
