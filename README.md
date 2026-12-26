# Hemlock

Hemlock is a systems programming language that emphasizes reliable high performance parallel
computation. Hemlock synthesizes the expressive type and module systems of [ML-family
languages](https://en.wikipedia.org/wiki/ML_(programming_language)), a unified parametric
effects/mutability/type system, and the shared-nothing message-passing parallelism of
[Erlang](https://erlang.org/).

## Getting Started with Development

Hemlock is a work in progress, and is not yet self hosting (i.e. it is written in OCaml rather than
Hemlock). As such, Hemlock may interest researchers and programming language developers, but it is
not yet suited for any sort of production use.

### Prerequisites

There are two separate methods for building the bootstrap compiler (Docker and Native). Follow
prerequisites for your preferred method.

#### Docker Prerequisites

Install [docker](https://docs.docker.com/engine/install/) (or
[podman](https://podman.io/docs/installation#installing-on-linux)).

Install [docker compose](https://docs.docker.com/desktop/setup/install/linux/) (or
[podman compose](https://github.com/containers/podman-compose#installation)).

Build and run the Hemlock docker image from the root of the Hemlock repo.

```sh
docker compose build dev
docker compose run dev
```

See [compose.yaml](./compose.yaml) for documentation about customizing the dev image.

#### Native Prerequisites

The bootstrap compiler depends on [OCaml](http://ocaml.org/) and the [Buck2](https://buck2.build/)
build system, as well as several ppx rewriters.  [opam](https://opam.ocaml.org/) is the recommended
mechanism for installing and maintaining an OCaml development environment. To install the necessary
dependencies into an existing opam repository, run

```sh
cd bootstrap
opam install --deps-only .
```

opam does not provide Buck2. [bootstrap/script/install_buck2.sh](bootstrap/script/install_buck2.sh)
installs the release that the docker images use into `/usr/local/bin`, or see the [Buck2
installation instructions](https://buck2.build/docs/getting_started/install/).

### Building

To build the bootstrap `hmc` Hemlock compiler and invoke the test suite, run

```sh
cd bootstrap
buck2 build //...
buck2 test //...
```

or, via the docker services defined in bootstrap, run
```sh
cd bootstrap
docker compose run --build build
docker compose run --build runtest
```

Buck2 uses the OCaml tools on `PATH`, so if your shell does not set up the opam environment, run
`opam exec -- buck2 ...` instead. The default `dev` build profile favors fast incremental builds;
`buck2 build -c hemlock.profile=release //...` builds with optimizations instead.

Each directory with a `BUCK` file is a package, e.g. `//bin/hocc`, and `//...` means every target.
For example, `buck2 run //bin/hocc:hocc -- -h` builds and runs `hocc`, `buck2 build //bin/hocc:hocc
--out hocc` copies the built `hocc` to `./hocc`, and `buck2 test //test/hocc/...` runs only the
`hocc` tests. See the [Buck2 documentation](https://buck2.build/docs/) for more details on building
and interacting with `hmc` via the build system.

The build uses Buck2's built-in OCaml rules, and wraps libraries the way dune does by naming
files: module `M` of library `Lib` is in file `lib__M.ml`, and alias module `Lib` (`lib.ml` and
`lib.mli`) exposes it as `Lib.M`. For example, `bootstrap/src/hmc/hmc__Scan.ml` is `Hmc.Scan`.
Adding, removing or renaming a library module requires updating the library's alias module (for
`Basis`, both `basis.ml` and `basis__.ml`). See [bootstrap/src/basis/BUCK](bootstrap/src/basis/BUCK)
and [bootstrap/build_defs/ocaml.bzl](bootstrap/build_defs/ocaml.bzl).

The Buck2 build does not yet generate the bootstrap standard library's odoc documentation, which
`dune build @doc` used to.

### License

This project is licensed under the MIT license; see the [LICENSE.md](LICENSE.md) file for details.
