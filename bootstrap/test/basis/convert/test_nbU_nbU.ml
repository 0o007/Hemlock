open! Basis.Rudiments
open! Basis

let test () =
  File.Fmt.stdout
  |> (fun formatter ->
    List.fold U8.([kv 0; kv 1; kv 127; kv 128; kv 255]) ~init:formatter ~f:(fun formatter u ->
      formatter
      |> Fmt.fmt "extend_to_u32 "
      |> U8.pp u
      |> Fmt.fmt " -> "
      |> U32.pp (U8.extend_to_u32 u)
      |> Fmt.fmt "\n"
    )
  )
  |> Fmt.fmt "\n"
  |> (fun formatter ->
    List.fold U32.([kv 0; kv 1; kv 255; kv 256; kv 511]) ~init:formatter ~f:(fun formatter u ->
      formatter
      |> Fmt.fmt "trunc_of_u32/narrow_of_u32_opt "
      |> U32.pp u
      |> Fmt.fmt " -> "
      |> U8.pp (U8.trunc_of_u32 u)
      |> Fmt.fmt "/"
      |> (Option.fmt U8.pp) (U8.narrow_of_u32_opt u)
      |> Fmt.fmt "\n"
    )
  )
  |> ignore

let _ = test ()
