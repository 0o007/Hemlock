open! Basis.Rudiments
open! Basis

let print s =
  File.Fmt.stdout |> Fmt.fmt s |> ignore

let print_mem i range =
  File.Fmt.stdout
  |> Fmt.fmt "mem "
  |> Uns.fmt i
  |> Fmt.fmt " "
  |> Range.Uns.pp range
  |> Fmt.fmt " -> "
  |> Bool.fmt (Range.Uns.mem i range)
  |> Fmt.fmt "\n"
  |> ignore

let test () =
  Range.Uns.iter (0 =:< 4) ~f:(fun i -> print_mem i (1 =:< 3));
  print "\n";
  Range.Uns.iter (0 =:< 4) ~f:(fun i -> print_mem i (3 =:< 1));
  print "\n";
  Range.Uns.iter (0 =:< 5) ~f:(fun i -> print_mem i (1 =:= 3));
  print "\n";
  Range.Uns.iter (0 =:< 3) ~f:(fun i -> print_mem i (1 =:= 1));
  print "\n";
  Range.Uns.iter (0 =:< 5) ~f:(fun i -> print_mem i (3 =:= 1))

let _ = test ()
