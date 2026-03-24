open Rudiments

let error_of_errno errno =
  Errno.of_uns_hlt (Int64.of_int errno)

module Flag = struct
  (* Modifications to Flag.t must be reflected in Hemlock_os.Openat.Flag. *)
  type t =
    | R_O
    | W
    | W_A
    | W_AO
    | W_C
    | W_O
    | RW
    | RW_A
    | RW_AO
    | RW_C
    | RW_O

  let to_os = function
    | R_O   -> Hemlock_os.Openat.Flag.R_O
    | W     -> Hemlock_os.Openat.Flag.W
    | W_A   -> Hemlock_os.Openat.Flag.W_A
    | W_AO  -> Hemlock_os.Openat.Flag.W_AO
    | W_C   -> Hemlock_os.Openat.Flag.W_C
    | W_O   -> Hemlock_os.Openat.Flag.W_O
    | RW    -> Hemlock_os.Openat.Flag.RW
    | RW_A  -> Hemlock_os.Openat.Flag.RW_A
    | RW_AO -> Hemlock_os.Openat.Flag.RW_AO
    | RW_C  -> Hemlock_os.Openat.Flag.RW_C
    | RW_O  -> Hemlock_os.Openat.Flag.RW_O
end

type t = Hemlock_os.Fd.t

let bytes_of_slice slice =
  let base = (Bytes.Cursor.index (Bytes.Slice.base slice)) in
  let container = (Bytes.Slice.container slice) in
  Stdlib.Bytes.init (Int64.to_int (Bytes.Slice.length slice)) (fun i ->
    Char.chr (Uns.trunc_to_int (U8.extend_to_uns (Array.get (base + (Int64.of_int i)) container)))
  )

let stdin = Hemlock_os.Fd.stdin
let stdout = Hemlock_os.Fd.stdout
let stderr = Hemlock_os.Fd.stderr

let fd t =
  Int64.of_int t

module Openat = struct
  type file = t
  type t = Hemlock_os.Ioring.completion

  let submit ?(flag=Flag.R_O) ?(mode=0o660L) path =
    let path_str = Path.to_string_replace path in
    let mode_int = Int64.to_int mode in
    match Hemlock_os.Openat.submit ~flags:(Flag.to_os flag) ~mode:mode_int path_str with
    | Error errno -> Error (error_of_errno errno)
    | Ok c -> Ok c

  let submit_hlt ?(flag=Flag.R_O) ?(mode=0o660L) path =
    match submit ~flag ~mode path with
    | Error error -> halt (Errno.to_string error)
    | Ok t -> t

  let complete t =
    match Hemlock_os.Openat.complete t with
    | Error errno -> Error (error_of_errno errno)
    | Ok fd -> Ok fd

  let complete_hlt t =
    match complete t with
    | Ok fd -> fd
    | Error error -> halt (Errno.to_string error)
end

module Open = Openat

let of_path ?flag ?mode path =
  match Openat.submit ?flag ?mode path with
  | Error error -> Error error
  | Ok open' -> Openat.complete open'

let of_path_hlt ?flag ?mode path =
  Openat.(submit_hlt ?flag ?mode path |> complete_hlt)

module Close = struct
  type file = t
  type t = Hemlock_os.Ioring.completion

  let submit file =
    match Hemlock_os.Close.submit file with
    | Error errno -> Error (error_of_errno errno)
    | Ok c -> Ok c

  let submit_hlt file =
    match submit file with
    | Error error -> halt (Errno.to_string error)
    | Ok t -> t

  let complete t =
    match Hemlock_os.Close.complete t with
    | Ok () -> None
    | Error errno -> Some (error_of_errno errno)

  let complete_hlt t =
    match complete t with
    | None -> ()
    | Some error -> halt (Errno.to_string error)
end

let close t =
  match Close.submit t with
  | Error error -> Some error
  | Ok close -> Close.complete close

let close_hlt t =
  Close.(submit_hlt t |> complete_hlt)

module Read = struct
  type file = t
  type t = Hemlock_os.Read.t

  let submit ?offset ?n ?buffer file =
    let n_int = match n with
      | None -> begin
          match buffer with
          | None -> Hemlock_os.Read.default_n
          | Some b -> Int64.to_int (Bytes.Slice.length b)
        end
      | Some n -> begin
          match buffer with
          | None -> Int64.to_int n
          | Some b -> Int64.to_int (Uns.min n (Bytes.Slice.length b))
        end
    in
    let offset_int = Option.map ~f:Int64.to_int offset in
    match Hemlock_os.Read.submit ?offset:offset_int ~n:n_int file with
    | Error errno -> Error (error_of_errno errno)
    | Ok os_t -> Ok os_t

  let submit_hlt ?offset ?n ?buffer file =
    match submit ?offset ?n ?buffer file with
    | Error error -> halt (Errno.to_string error)
    | Ok t -> t

  let complete os_t =
    match Hemlock_os.Read.complete os_t with
    | Error errno -> Error (error_of_errno errno)
    | Ok (stdlib_bytes, n_read) ->
      let n_uns = Int64.of_int n_read in
      let container = Array.init (0L =:< n_uns) ~f:(fun i ->
        U8.of_char (Stdlib.Bytes.get stdlib_bytes (Int64.to_int i))
      ) in
      Ok (Bytes.Slice.init container)

  let complete_hlt t =
    match complete t with
    | Ok buffer -> buffer
    | Error error -> halt (Errno.to_string error)
end

let read ?offset ?n ?buffer t =
  match Read.submit ?offset ?n ?buffer t with
  | Error error -> Error error
  | Ok read -> Read.complete read

let read_hlt ?offset ?n ?buffer t =
  Read.(submit_hlt ?offset ?n ?buffer t |> complete_hlt)

module Write = struct
  type file = t
  type t = {
    os_t: Hemlock_os.Write.t;
    buffer: Bytes.Slice.t;
  }

  let submit ?offset buffer file =
    let stdlib_bytes = bytes_of_slice buffer in
    let offset_int = Option.map ~f:Int64.to_int offset in
    match Hemlock_os.Write.submit ?offset:offset_int stdlib_bytes file with
    | Error errno -> Error (error_of_errno errno)
    | Ok os_t -> Ok { os_t; buffer }

  let submit_hlt ?offset buffer file =
    match submit ?offset buffer file with
    | Error error -> halt (Errno.to_string error)
    | Ok t -> t

  let complete { os_t; buffer } =
    match Hemlock_os.Write.complete os_t with
    | Error errno -> Error (error_of_errno errno)
    | Ok n_written ->
      let base = Bytes.(Slice.base buffer |> Cursor.seek (Int64.of_int n_written)) in
      let past = Bytes.Slice.past buffer in
      Ok (Bytes.Slice.of_cursors ~base ~past)

  let complete_hlt t =
    match complete t with
    | Ok buffer -> buffer
    | Error error -> halt (Errno.to_string error)
end

let write ?offset buffer t =
  let rec f buffer t = begin
    match Bytes.Slice.length buffer = 0L with
    | true -> None
    | false -> begin
        match Write.submit ?offset buffer t with
        | Error error -> Some error
        | Ok write -> begin
            match Write.complete write with
            | Error error -> Some error
            | Ok buffer -> f buffer t
          end
      end
  end in
  f buffer t

let write_hlt ?offset buffer t =
  let rec f buffer t = begin
    match Bytes.Slice.length buffer = 0L with
    | true -> ()
    | false -> f Write.(submit_hlt ?offset buffer t |> complete_hlt) t
  end in
  f buffer t

module Stream = struct
  type file = t
  type t = Bytes.Slice.t Stream.t

  let of_file file =
    let f file = begin
      match read file with
      | Error _ -> None
      | Ok buffer -> begin
          match (Bytes.Slice.length buffer) > 0L with
          | false -> begin
              let _ = close file in
              None
            end
          | true -> Some (buffer, file)
        end
    end in
    Stream.init_indef file ~f

  let write file t =
    let rec fn file t = begin
      match Lazy.force t with
      | Stream.Nil -> None
      | Stream.Cons(buffer, t') -> begin
          match write buffer file with
          | Some error -> Some error
          | None -> fn file t'
        end
    end in
    fn file t

  let write_hlt file t =
    let rec fn file t = begin
      match Lazy.force t with
      | Stream.Nil -> ()
      | Stream.Cons(buffer, t') -> begin
          write_hlt buffer file;
          fn file t'
        end
    end in
    fn file t
end

module Fmt = struct
  let bufsize_default = 4096L

  let of_t ?(bufsize=bufsize_default) t : (module Fmt.Formatter) =
    (module struct
      type nonrec t = {
        file: t;
        bufsize: uns;
        mutable buf: Bytes.t option;
        mutable pos: Bytes.Cursor.t option;
      }

      let state = {
        file=t;
        bufsize;
        buf=None;
        pos=None;
      }

      let fmt s t =
        let slice = Bytes.Slice.of_string_slice (String.C.Slice.of_string s) in
        match Bytes.Slice.length slice, t.bufsize with
        | 0L, _ -> t (* No-op. *)
        | _, 0L -> begin
            (* Unbuffered. *)
            write_hlt slice t.file;
            t
          end
        | _ -> begin
            (* Initialize buf/pos if this is the first write. *)
            let () = match t.buf with
              | None -> begin
                  let buf = Array.init (0L =:< bufsize) ~f:(fun _ -> U8.zero) in
                  t.buf <- Some buf;
                  t.pos <- Some (Bytes.Cursor.hd buf)
                end
              | Some _ -> ()
            in

            (* Fill/flush buf repeatedly until it is not full. *)
            let rec fn t slice = begin
              match t.buf, t.pos with
              | Some buf, Some pos -> begin
                  let pos_index = Bytes.Cursor.index pos in
                  let buf_avail = t.bufsize - pos_index in
                  let slice_length = Bytes.Slice.length slice in
                  match (Bytes.Slice.length slice) < buf_avail with
                  | true -> begin
                      (* Partial fill. *)
                      let buf_range = (pos_index =:< (pos_index + slice_length)) in
                      Array.Slice.blit (Array.Slice.init ~range:(Bytes.Slice.range slice)
                        (Bytes.Slice.container slice)) (Array.Slice.init ~range:buf_range buf);
                      t.pos <- Some (Bytes.Cursor.seek (Uns.bits_to_sint slice_length) pos);
                      t
                    end
                  | false -> begin
                      (* Complete fill. *)
                      let slice_base = Bytes.Slice.base slice in
                      let slice_mid = Bytes.Cursor.seek (Uns.bits_to_sint buf_avail) slice_base in
                      let slice_range =
                        (Bytes.Cursor.index slice_base =:< Bytes.Cursor.index slice_mid) in
                      let buf_range = (pos_index =:< t.bufsize) in
                      Array.Slice.blit
                        (Array.Slice.init ~range:slice_range (Bytes.Slice.container slice))
                        (Array.Slice.init ~range:buf_range buf);
                      (* Flush. *)
                      write_hlt (Bytes.Slice.init ~range:(0L =:< t.bufsize) buf) t.file;

                      let slice' = Bytes.Slice.of_cursors ~base:slice_mid
                          ~past:(Bytes.Slice.past slice) in
                      t.pos <- Some (Bytes.Cursor.hd buf);
                      fn t slice'
                    end
                end
              | _ -> not_reached ()
            end in
            fn t slice
          end

      let sync t =
        let () = match t.buf, t.pos with
          | Some buf, Some pos -> begin
              if (Bytes.Cursor.index pos) > 0L then begin
                write_hlt (Bytes.Slice.init ~range:(0L =:< Bytes.Cursor.index pos) buf) t.file;
                t.pos <- Some (Bytes.Cursor.hd buf);
              end;
              ()
            end
          | _ -> ()
        in
        Fmt.Synced t
    end)

  let stdout = of_t stdout

  let stderr = of_t ~bufsize:0L stderr

  let sink : (module Fmt.Formatter) =
    (module struct
      type t = unit
      let state = ()
      let fmt _s t =
        t
      let sync t =
        Fmt.Synced t
    end)

  let teardown () =
    let _ = Fmt.flush stdout in
    ()
end

let () = Stdlib.at_exit (fun () ->
  let _ = Fmt.teardown () in
  ()
)
