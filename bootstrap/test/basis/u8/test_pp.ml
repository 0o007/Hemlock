open! Basis.Rudiments
open! Basis
open U8

let test () =
  let rec print_xs xs = begin
    match xs with
    | [] -> ()
    | x :: xs' -> begin
        File.Fmt.stdout
        |> fmt ~alt:true ~zpad:true ~width:8 ~radix:Radix.Bin ~pretty:true x
        |> Fmt.fmt ", "
        |> fmt ~alt:true ~zpad:true ~width:3 ~radix:Radix.Oct ~pretty:true x
        |> Fmt.fmt ", "
        |> pp x
        |> Fmt.fmt ", "
        |> fmt ~alt:true ~zpad:true ~width:2 ~radix:Radix.Hex ~pretty:true x
        |> Fmt.fmt "\n"
        |> ignore;
        print_xs xs'
      end
  end in
  print_xs [
    min_value;
    kv 42;
    max_value;
  ]

let test2 () =
  let rec fn = function
    | [] -> ()
    | x :: xs' -> begin
        File.Fmt.stdout
        |> pp x
        |> Fmt.fmt " "
        |> fmt ~alt:true ~zpad:true ~width:2 ~radix:Radix.Hex ~pretty:true x
        |> Fmt.fmt "\n"
        |> ignore;
        fn xs'
      end
  in
  fn [kv 0; kv 1; kv 42; kv 255]

let _ = test ()
let _ = test2 ()
