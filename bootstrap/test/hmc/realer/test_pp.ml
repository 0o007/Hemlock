open! Basis.Rudiments
open! Basis
open! Hmc
open Hmc.Realer

let test () =
  let rec fn = function
    | [] -> ()
    | x :: xs' -> begin
        File.Fmt.stdout
        |> pp x
        |> Fmt.fmt "\n"
        |> ignore;
        fn xs'
      end
  in
  fn [
    zero;
    one;
    inf;
    nan;
    neg zero;
    neg one;
    neg inf;
    create ~sign:Neg ~exponent:(Zint.of_uns 0) ~mantissa:(Nat.of_uns 0x1f0f);
    create ~sign:Neg ~exponent:(Zint.of_uns 42) ~mantissa:(Nat.of_uns 0x1f0f);

    (* Denormalized mantissas. *)
    create ~sign:Neg ~exponent:(Zint.of_uns 42) ~mantissa:(Nat.of_uns 0x1f0e);
    create ~sign:Neg ~exponent:(Zint.of_uns 42) ~mantissa:(Nat.of_uns 0x1f0c);
    create ~sign:Neg ~exponent:(Zint.of_uns 42) ~mantissa:(Nat.of_uns 0x1f08);
    (* Same as above, but with normalized mantissas. *)
    create ~sign:Neg ~exponent:(Zint.of_uns 42) ~mantissa:(Nat.of_uns 0xf87);
    create ~sign:Neg ~exponent:(Zint.of_uns 42) ~mantissa:(Nat.of_uns 0x7c3);
    create ~sign:Neg ~exponent:(Zint.of_uns 42) ~mantissa:(Nat.of_uns 0x3e1);
  ]

let _ = test ()
