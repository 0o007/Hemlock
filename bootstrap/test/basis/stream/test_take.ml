open! Basis.Rudiments
open! Basis
open Stream

let test () =
  let rec test_take_up_to i l n =
    (* l + 1 so that we test taking one more than the stream contains *)
    match i <= l + 1, l <= n with
    | _, false -> ()
    | false, _ -> test_take_up_to 0 (succ l) n
    | true, true -> begin
        let t = init (0 =:< l) ~f:(fun i -> i) in
        let t' = take i t in
        File.Fmt.stdout
        |> Fmt.fmt "take "
        |> (pp Uns.pp) t
        |> Fmt.fmt " "
        |> Uns.pp i
        |> Fmt.fmt " = "
        |> (pp Uns.pp) t'
        |> Fmt.fmt "\n"
        |> ignore;
        test_take_up_to (succ i) l n
      end in
  test_take_up_to 0 0 3

let _ = test ()
