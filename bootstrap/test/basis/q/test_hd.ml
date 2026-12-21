open! Basis.Rudiments
open! Basis
open Q

let test () =
  let rec fn i n t = begin
    match i <= n with
    | false -> ()
    | true -> begin
        let elm = hd t in
        File.Fmt.stdout
        |> Fmt.fmt "hd "
        |> (pp Uns.pp) t
        |> Fmt.fmt " = "
        |> Uns.pp elm
        |> Fmt.fmt "\n"
        |> ignore;
        fn (succ i) n (push_back i t)
      end
  end in
  (* halts if we start with empty *)
  fn 1 4 (push_back 0 empty)

let _ = test ()
