open! Basis.Rudiments
open! Basis
open Array

let test () =
  let test arr x = begin
    File.Fmt.stdout
    |> Fmt.fmt "insert "
    |> (pp Uns.pp) arr
    |> Fmt.fmt " "
    |> Uns.pp x
    |> Fmt.fmt " ->"
    |> ignore;
    let rec fn i n = begin
      match i > n with
      | true -> ()
      | false -> begin
          let arr' = insert i x arr in
          File.Fmt.stdout
          |> Fmt.fmt " "
          |> (pp Uns.pp) arr'
          |> ignore;
          fn (succ i) n
        end
    end in
    fn 0 (length arr);
    File.Fmt.stdout |> Fmt.fmt "\n" |> ignore
  end in
  test [||] 0;
  test [|0|] 1;
  test [|0; 1|] 2;
  test [|0; 1; 2|] 3

let _ = test ()
