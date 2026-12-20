open! Basis.Rudiments
open! Basis
open I64

let test () =
  let rec test_xs xs = begin
    match xs with
    | [] -> ()
    | x :: xs' -> begin
        let s = Sint.trunc_of_i64 x in
        let sx = Sint.extend_to_i64 s in
        File.Fmt.stdout
        |> Fmt.fmt "to_sint "
        |> fmt ~alt:true ~zpad:true ~width:16 ~radix:Radix.Hex ~pretty:true x
        |> Fmt.fmt " -> "
        |> Sint.fmt ~alt:true ~zpad:true ~width:16 ~radix:Radix.Hex ~pretty:true s
        |> Fmt.fmt "; of_sint -> "
        |> fmt ~alt:true ~zpad:true ~width:16 ~radix:Radix.Hex ~pretty:true sx
        |> Fmt.fmt "\n"
        |> ignore;
        test_xs xs'
      end
  end in
  let xs = [
    zero;
    one;
    neg_one;
    Sint.(extend_to_i64 min_value);
    Sint.(extend_to_i64 max_value);
    min_value;
    max_value;
  ] in
  test_xs xs

let _ = test ()
