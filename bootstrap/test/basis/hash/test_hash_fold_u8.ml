open! Basis.Rudiments
open! Basis
open Hash

let test () =
  let hash_fold u8s t = begin
    State.Gen.init t
    |> State.Gen.fold_u8 Stdlib.(Int64.of_int (Array.length u8s)) ~f:(fun i ->
      Stdlib.(Array.get u8s Int64.(to_int i))
    )
    |> State.Gen.fini
  end in
  let rec test_hash_fold u8s_list = begin
    match u8s_list with
    | [] -> ()
    | u8s :: u8s_list' -> begin
        File.Fmt.stdout
        |> Fmt.fmt "hash_fold "
        |> (Array.pp (Uns.fmt ~alt:true ~zpad:true ~width:2 ~radix:Radix.Hex)) u8s
        |> Fmt.fmt " -> "
        |> pp (t_of_state State.(hash_fold u8s empty))
        |> Fmt.fmt "\n"
        |> ignore;
        test_hash_fold u8s_list'
      end
  end in
  (* These test inputs were manually verified against the reference MurmurHash3 implementation. *)
  let u8s_list = [
    [||];

    [|0|];

    [|0xef; 0xcd; 0xab; 0x89; 0x67; 0x45; 0x23; 0x01;
      0x10; 0x32; 0x54; 0x76; 0x98; 0xba; 0xdc; 0xfe|];

    [|0; 0; 0; 0; 0; 0; 0; 0;
      0; 0; 0; 0; 0; 0; 0; 0|];

    [|0x10; 0x32; 0x54; 0x76; 0x98; 0xba; 0xdc; 0xfe;
      0xef; 0xcd; 0xab; 0x89; 0x67; 0x45; 0x23; 0x01|];

    [|0xef; 0xcd; 0xab; 0x89; 0x67; 0x45; 0x23; 0x01;
      0x10; 0x32; 0x54; 0x76; 0x98; 0xba; 0xdc; 0xfe;

      0; 0; 0; 0; 0; 0; 0; 0;
      0; 0; 0; 0; 0; 0; 0; 0;

      0x10; 0x32; 0x54; 0x76; 0x98; 0xba; 0xdc; 0xfe;
      0xef; 0xcd; 0xab; 0x89; 0x67; 0x45; 0x23; 0x01|]
  ] in
  test_hash_fold u8s_list

let _ = test ()
