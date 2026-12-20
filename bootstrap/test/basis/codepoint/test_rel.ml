open! Basis.Rudiments
open! Basis
open Codepoint

let pp_uns_x u formatter =
  formatter |> Uns.fmt ~alt:true ~zpad:true ~width:16 ~radix:Radix.Hex u

let pp_x cp formatter =
  formatter |> pp_uns_x (extend_to_uns cp)

let test () =
  let fn x y formatter = begin
    let f_cmp cmp_s x y cmp formatter = begin
      formatter |> Fmt.fmt cmp_s |> Fmt.fmt " " |> pp_x x |> Fmt.fmt " " |> pp_x y |> Fmt.fmt " -> "
      |> Cmp.pp cmp |> Fmt.fmt "\n"
    end in
    let f_rel x rel_s y rel formatter = begin
      formatter |> pp_x x |> Fmt.fmt " " |> Fmt.fmt rel_s |> Fmt.fmt " " |> pp_x y |> Fmt.fmt " -> "
      |> Bool.pp rel |> Fmt.fmt "\n"
    end in
    formatter
    |> f_cmp "cmp" x y (cmp x y)
    |> f_rel x ">=" y (x >= y)
    |> f_rel x "<=" y (x <= y)
    |> f_rel x "=" y (x = y)
    |> f_rel x ">" y (x > y)
    |> f_rel x "<" y (x < y)
    |> f_rel x "<>" y (x <> y)
    |> f_cmp "ascending" x y (ascending x y)
    |> f_cmp "descending" x y (descending x y)
  end in
  let fn2 t min max formatter = begin
    formatter
    |> Fmt.fmt "\nclamp ~min:"
    |> pp_x min
    |> Fmt.fmt " ~max:"
    |> pp_x max
    |> Fmt.fmt " "
    |> pp_x t
    |> Fmt.fmt " -> "
    |> pp_x (clamp ~min ~max t)
    |> Fmt.fmt "\nbetween ~low:"
    |> pp_x min
    |> Fmt.fmt " ~high:"
    |> pp_x max
    |> Fmt.fmt " "
    |> pp_x t
    |> Fmt.fmt " -> "
    |> Bool.pp (between ~low:min ~high:max t)
    |> Fmt.fmt "\n"
  end in
  File.Fmt.stdout
  |> fn (kv 0) (kv 0x10_0000)
  |> Fmt.fmt "\n"
  |> fn (kv 0) (kv 0x10_ffff)
  |> Fmt.fmt "\n"
  |> fn (kv 0x10_0000) (kv 0x10_ffff)
  |> fn2 (kv 0x0f_fffe) (kv 0x0f_ffff) (kv 0x10_0001)
  |> fn2 (kv 0x0f_ffff) (kv 0x0f_ffff) (kv 0x10_0001)
  |> fn2 (kv 0x10_0000) (kv 0x0f_ffff) (kv 0x10_0001)
  |> fn2 (kv 0x10_0001) (kv 0x0f_ffff) (kv 0x10_0001)
  |> fn2 (kv 0x10_0002) (kv 0x0f_ffff) (kv 0x10_0001)

let _ = test ()
