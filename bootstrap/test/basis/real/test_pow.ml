open! Basis.Rudiments
open! Basis
open Real

let test () =
  let rec fn pairs = begin
    match pairs with
    | [] -> ()
    | (b, x) :: pairs' -> begin
        let xf = of_sint x in
        File.Fmt.stdout
        |> Fmt.fmt "** pow "
        |> fmt ~alt:true ~radix:Radix.Hex b
        |> Fmt.fmt " ~p:"
        |> Sint.pp x
        |> Fmt.fmt " -> "
        |> fmt ~alt:true ~radix:Radix.Hex (b ** xf)
        |> Fmt.fmt " "
        |> fmt ~alt:true ~radix:Radix.Hex (pow b ~p:xf)
        |> Fmt.fmt "\n"
        |> ignore;
        fn pairs'
      end
  end in
  fn [
    (3., Sint.kv (-3));
    (-1., Sint.kv 61);
    (1., Sint.kv 61);
    (2., Sint.kv (-1));
    (2., Sint.kv 0);
    (2., Sint.kv 1);
    (2., Sint.kv 2);
    (2., Sint.kv 61);
    (10., Sint.kv 7);
    ((ex 1.), Sint.kv (-1));
    ((ex 1.), Sint.kv 0);
    ((ex 1.), Sint.kv 1);
    ((ex 1.), Sint.kv 2);
  ]

let _ = test ()
