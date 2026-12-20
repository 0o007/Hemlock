open! Basis.Rudiments
open! Basis
open Array

let test () =
  let test_is_sorted arr = begin
    File.Fmt.stdout
    |> Fmt.fmt "is_sorted "
    |> (pp Uns.pp) arr
    |> Fmt.fmt ": not strict -> "
    |> Bool.pp (is_sorted arr ~cmp:Uns.cmp)
    |> Fmt.fmt ", strict -> "
    |> Bool.pp (is_sorted ~strict:true arr ~cmp:Uns.cmp)
    |> Fmt.fmt "\n"
    |> ignore
  end in
  test_is_sorted [||];
  test_is_sorted [|0|];
  test_is_sorted [|0; 0|];
  test_is_sorted [|0; 1|];
  test_is_sorted [|1; 0|];
  test_is_sorted [|0; 1; 1|];
  test_is_sorted [|0; 1; 2|];
  test_is_sorted [|0; 2; 1|]

let _ = test ()
