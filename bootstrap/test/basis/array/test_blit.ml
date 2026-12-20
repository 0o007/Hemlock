open! Basis.Rudiments
open! Basis
open Array

let test () =
  (* Test on separate arrays. *)
  let test_blit2 r0 arr0 r1 arr1 = begin
    let _ =
      File.Fmt.stdout
      |> Fmt.fmt "blit "
      |> Range.Uns.pp r0
      |> Fmt.fmt " "
      |> (fmt Uns.fmt) arr0
      |> Fmt.fmt " "
      |> Range.Uns.pp r1
      |> Fmt.fmt " "
      |> (fmt Uns.fmt) arr1
      |> Fmt.fmt " -> "
    in
    Slice.blit (Slice.init ~range:r0 arr0) (Slice.init ~range:r1 arr1);
    File.Fmt.stdout
    |> (fmt Uns.fmt) arr1
    |> Fmt.fmt "\n"
    |> ignore
  end in
  (* Test on single array, with potential for overlap. *)
  let test_blit1 r0 r1 arr = begin
    let _ =
      File.Fmt.stdout
      |> Fmt.fmt "blit "
      |> Range.Uns.pp r0
      |> Fmt.fmt " "
      |> Range.Uns.pp r1
      |> Fmt.fmt " "
      |> (fmt Uns.fmt) arr
      |> Fmt.fmt " -> "
    in
    Slice.blit (Slice.init ~range:r0 arr) (Slice.init ~range:r1 arr);
    File.Fmt.stdout
    |> (fmt Uns.fmt) arr
    |> Fmt.fmt "\n"
    |> ignore
  end in
  test_blit2 (0 =:< 0) [||] (0 =:< 0) [||];
  test_blit2 (0 =:< 1) [|0|] (0 =:< 1) [|1|];
  test_blit2 (1 =:< 2) [|0; 1|] (0 =:< 1) [|2|];
  test_blit2 (0 =:< 1) [|0|] (1 =:< 2) [|1; 2|];
  test_blit2 (0 =:< 2) [|0; 1|] (0 =:< 2) [|2; 3|];
  test_blit2 (1 =:< 3) [|0; 1; 2|] (0 =:< 2) [|3; 4; 5|];
  test_blit2 (0 =:< 3) [|0; 1; 2|] (0 =:< 3) [|3; 4; 5|];

  let arr = [|0; 1; 2; 3|] in
  test_blit1 (0 =:< 4) (0 =:< 4) arr;
  test_blit1 (0 =:< 3) (0 =:< 3) arr;
  test_blit1 (1 =:< 3) (1 =:< 3) arr;
  test_blit1 (1 =:< 4) (1 =:< 4) arr;

  let arr = [|0; 1; 2; 3|] in
  test_blit1 (0 =:< 1) (2 =:< 3) arr;

  let arr = [|0; 1; 2; 3|] in
  test_blit1 (2 =:< 3) (0 =:< 1) arr;

  let arr = [|0; 1; 2; 3|] in
  test_blit1 (0 =:< 3) (1 =:< 4) arr;

  let arr = [|0; 1; 2; 3|] in
  test_blit1 (1 =:< 4) (0 =:< 3) arr;

  let arr = [|0; 1; 2; 3; 4|] in
  test_blit1 (1 =:< 3) (2 =:< 4) arr;

  let arr = [|0; 1; 2; 3; 4|] in
  test_blit1 (2 =:< 4) (1 =:< 3) arr

let _ = test ()
