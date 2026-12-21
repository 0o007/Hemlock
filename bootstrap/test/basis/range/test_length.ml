open! Basis.Rudiments
open! Basis

let test () =
  File.Fmt.stdout
  |> Fmt.fmt "length [0..0) -> " |> (Range.pp_length Uns.pp) (Range.Uns.length (0 =:< 0))
  |> Fmt.fmt "\n"
  |> Fmt.fmt "length [0..3) -> " |> (Range.pp_length Uns.pp) (Range.Uns.length (0 =:< 3))
  |> Fmt.fmt "\n"
  |> Fmt.fmt "length [253u8..2u8) -> "
  |> (Range.pp_length U8.pp) Range.U8.(length (U8.kv 253 =:< U8.kv 2)) |> Fmt.fmt "\n"
  |> Fmt.fmt "length [-2i..2i) -> "
  |> (Range.pp_length Sint.pp) Range.Sint.(length (Sint.kv (-2) =:< Sint.kv 2)) |> Fmt.fmt "\n"
  |> Fmt.fmt "length [0..0] -> " |> (Range.pp_length Uns.pp) (Range.Uns.length (0 =:= 0))
  |> Fmt.fmt "\n"
  |> Fmt.fmt "length [0..3] -> " |> (Range.pp_length Uns.pp) (Range.Uns.length (0 =:= 3))
  |> Fmt.fmt "\n"
  |> Fmt.fmt "length [2..1] -> " |> (Range.pp_length Uns.pp) (Range.Uns.length (2 =:= 1))
  |> Fmt.fmt "\n"
  |> Fmt.fmt "length [253u8..2u8] -> "
  |> (Range.pp_length U8.pp) Range.U8.(length (U8.kv 253 =:= U8.kv 2)) |> Fmt.fmt "\n"
  |> Fmt.fmt "length [2u8..1u8] -> "
  |> (Range.pp_length U8.pp) Range.U8.(length (U8.kv 2 =:= U8.kv 1)) |> Fmt.fmt "\n"
  |> Fmt.fmt "length [3u8..1u8] -> "
  |> (Range.pp_length U8.pp) Range.U8.(length (U8.kv 3 =:= U8.kv 1)) |> Fmt.fmt "\n"
  |> Fmt.fmt "length [1u8..255u8] -> "
  |> (Range.pp_length U8.pp) Range.U8.(length (U8.kv 1 =:= U8.kv 255)) |> Fmt.fmt "\n"
  |> Fmt.fmt "length [255u8..0u8] -> "
  |> (Range.pp_length U8.pp) Range.U8.(length (U8.kv 255 =:= U8.kv 0)) |> Fmt.fmt "\n"
  |> Fmt.fmt "length [0u8..255u8] -> "
  |> (Range.pp_length U8.pp) Range.U8.(length (U8.kv 0 =:= U8.kv 255)) |> Fmt.fmt "\n"
  |> Fmt.fmt "length [1u8..0u8] -> "
  |> (Range.pp_length U8.pp) Range.U8.(length (U8.kv 1 =:= U8.kv 0)) |> Fmt.fmt "\n"
  |> ignore

let _ = test ()
