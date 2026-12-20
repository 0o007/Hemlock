open! Basis.Rudiments
open! Basis
open Real

let test () =
  Range.Sint.(iter Sint.(kv 1 =:= kv 40)) ~f:(fun n ->
    let x = (of_sint n) / 4. in
    File.Fmt.stdout
    |> Fmt.fmt "lngamma "
    |> fmt ~pmode:Fmt.Fixed ~precision:2 ~notation:Fmt.RadixPoint x
    |> Fmt.fmt " -> "
    |> fmt ~pmode:Fmt.Fixed ~precision:9 ~notation:Fmt.RadixPoint (lngamma x)
    |> Fmt.fmt "\n"
    |> ignore
  );

  let rec fn xs = begin
    match xs with
    | [] -> ()
    | x :: xs' -> begin
        File.Fmt.stdout
        |> Fmt.fmt "lngamma "
        |> pp x
        |> Fmt.fmt " -> "
        |> fmt ~pmode:Fmt.Fixed ~precision:5 ~notation:Fmt.Normalized (lngamma x)
        |> Fmt.fmt "\n"
        |> ignore;
        fn xs'
      end
  end in
  fn [neg_inf; -1.; -0.; 0.; inf; nan]

let _ = test ()
