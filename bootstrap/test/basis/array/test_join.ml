open! Basis.Rudiments
open! Basis
open Array

let test () =
  let test ?sep arrs = begin
    File.Fmt.stdout
    |> Fmt.fmt "join"
    |> (fun formatter ->
      match sep with
      | None -> formatter
      | Some sep -> formatter |> Fmt.fmt " ~sep:" |> (pp Uns.pp) sep
    )
    |> Fmt.fmt " "
    |> (List.pp (pp Uns.pp)) arrs
    |> Fmt.fmt " -> "
    |> (pp Uns.pp) (join ?sep arrs)
    |> Fmt.fmt "\n"
    |> ignore
  end in
  test [];
  test [[||]];
  test [[||]; [||]];
  test [[||]; [||]; [||]];

  test [[|0|]];

  test [[|0|]; [||]];
  test [[||]; [|0|]];
  test [[|0|]; [|1|]];

  test [[|0|]; [||]; [||]];
  test [[||]; [|0|]; [||]];
  test [[||]; [||]; [|0|]];
  test [[|0|]; [|1|]; [||]];
  test [[|0|]; [||]; [|1|]];
  test [[|0|]; [|1|]; [|2|]];

  test ~sep:[|3|] [];
  test ~sep:[|3|] [[||]];
  test ~sep:[|3|] [[||]; [||]];
  test ~sep:[|3|] [[||]; [||]; [||]];

  test ~sep:[|3|] [[|0|]];

  test ~sep:[|3|] [[|0|]; [||]];
  test ~sep:[|3|] [[||]; [|0|]];
  test ~sep:[|3|] [[|0|]; [|1|]];

  test ~sep:[|3|] [[|0|]; [||]; [||]];
  test ~sep:[|3|] [[||]; [|0|]; [||]];
  test ~sep:[|3|] [[||]; [||]; [|0|]];
  test ~sep:[|3|] [[|0|]; [|1|]; [||]];
  test ~sep:[|3|] [[|0|]; [||]; [|1|]];
  test ~sep:[|3|] [[|0|]; [|1|]; [|2|]]

let _ = test ()
