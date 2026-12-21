open! Basis.Rudiments
open! Basis
open U8

let test () =
  let rec fn = function
    | [] -> ()
    | x :: xs' -> begin
        let _ =
          File.Fmt.stdout
          |> fmt ~alt:true ~zpad:true ~width:8 ~radix:Radix.Bin ~pretty:true x
          |> Fmt.fmt ", "
          |> fmt ~alt:true ~zpad:true ~width:3 ~radix:Radix.Oct ~pretty:true x
          |> Fmt.fmt ", "
          |> pp x
          |> Fmt.fmt ", "
          |> fmt ~alt:true ~zpad:true ~width:2 ~radix:Radix.Hex ~pretty:true x
          |> Fmt.fmt "\n"
        in
        fn xs'
      end
  in
  fn [kv 0; kv 1; kv 42; kv 255]

let _ = test ()
