# Changelog

## [1.34.0] - 2027-01-01

### Changed

- alef 1.6.0. It removes Intel macOS (`x86_64-apple-darwin`) support: loading a configuration that still asks for it
  fails. The 1.6.0 changelog also lists other breaking changes since 1.5.0; read it before regenerating.
- maven 3.10.3, nextest 0.9.155, opentofu 1.13.14 and aws-cli 2.44.11.

## [1.33.0] - 2026-12-31

### Changed

- poly moved to `polylint/polylint`, so its baseline key is now `github:polylint/polylint`; the version is unchanged.
  Rename the pin in `mise.toml`, every `#MISE tools=` line and `[overrides]`, then run `mise lock`. `check` reports a
  `github:Goldziher/poly` pin as drift.

## [1.32.0] - 2026-12-29

### Changed

- alef 1.5.0. The 1.4.0 and 1.5.0 changelogs list breaking changes since 1.3.1 in the Python bindings and stubs, the
  C FFI trait bridges and their C#, Go, Java and Zig hosts, the e2e generators and the Rust API; read them before
  regenerating.

## [1.31.0] - 2026-12-27

### Changed

- alef 1.3.1, the first published release of alef 1.3. Its 1.3.0 changelog lists breaking changes since 1.2.0 in the
  C header and in the Swift, C# and Linux C FFI bindings; read it before regenerating.

## [1.30.0] - 2026-12-26

### Changed

- alef 1.2.0. Its changelog lists breaking changes since 1.0.3 in generated bindings, the C ABI and generated
  `poly.toml` files; read it before regenerating.
- pnpm 12.31.0 and poly 0.40.1.

## [1.29.0] - 2026-12-25

### Changed

- poly 0.40.0. `poly fmt` formats Ruby with rbcop when a `.rubocop.yml` governs the file and with rubyfmt
  otherwise, so a repository needs no RuboCop of its own. rbcop's `convention` and `refactor` offences now fail
  `poly lint`; `[lint.ruby.rbcop] fail_level = "warning"` keeps them as warnings.
- rust 1.101.0, adrlint 0.5.5, sccache 0.23.0, opentofu 1.13.13 and aws-cli 2.44.8.

## [1.28.0] - 2026-12-24

### Added

- `rust-test` task set: `rust:test` runs cargo-nextest and then the doctests, with the org nextest defaults shipped
  as a tool config. `RUST_DOCTESTS = "false"` skips the doctests in a repository with only binaries.

### Changed

- poly 0.39.0. It removes the pyrefly backend: a `poly.toml` with `[python-types] backend = "pyrefly"` now fails, and
  ty is the only type checker. Ruby files are linted in-process by rbcop.

## [1.27.16] - 2026-12-24

### Changed

- alef 1.0.3.
- The `plugin-runtime` task set tests Hermes with mcp 1.30.0 and PyYAML 6.0.5.

### Fixed

- The `docs-site` and `docs-snippets` tasks declare `shell = "bash -c"`. They use `${DOCS_DIR:-docs-site}`, which the
  current mise reports as not portable to the default Windows shell.

## [1.27.15] - 2026-12-23

### Changed

- alef 1.0.2.

### Fixed

- The `alef` task set no longer passes `verify --exit-code`, which alef 1.0 removed.

## [1.27.14] - 2026-12-21

### Changed

- alef 0.135.24, node 26.15.1, pnpm 12.30.1, uv 0.14.0, sccache 0.22.0, cargo-nextest 0.9.154, cargo-zigbuild 0.25.1,
  wasm-pack 0.15.2, gh 2.108.0, yq 4.55.1, opentofu 1.13.12 and aws-cli 2.44.5.
- The `governance-check` and `plugin` task sets move to the matching tool versions.

### Fixed

- This repository's own `mise.toml` still pinned node 26.15.0 while the baseline says 26.15.1, so
  `toolchains.py check --baseline baseline.toml` failed its own CI.

## [1.27.13] - 2026-12-14

### Changed

- alef 0.135.23 (Swift e2e string assertions on a Codable `Json` field).

## [1.27.12] - 2026-12-14

### Changed

- alef 0.135.22 (the csharp coverage fixture fix; no generator change).

## [1.27.11] - 2026-12-13

### Changed

- uv 0.13.15 and cargo-zigbuild 0.25.0, applied from the Renovate proposal ([#42](https://github.com/xberg-io/toolchains/pull/42)).

### Fixed

- This repository's own `mise.toml` still pinned python 3.15.2 while the baseline says 3.15.3, so
  `toolchains.py check --baseline baseline.toml` failed its own CI.

## [1.27.10] - 2026-12-13

### Fixed

- `mise.lock` was not refreshed by the 1.27.9 baseline bump: python stayed locked to the 3.15.2 download URL under the
  3.15.3 name, so `mise install --locked` (and this repository's own CI) refused to install it.

## [1.27.9] - 2026-12-13

### Changed

- alef 0.135.21: the FFI crate's manifest takes `[crates.ffi.extra_dependencies]`, so a binding can pin exact tokio
  features instead of the scaffold's `full` ([#1102](https://github.com/xberg-io/alef/issues/1102)); a Rustler DTO
  parameter accepts a serialized request again while keeping the native term first
  ([#1104](https://github.com/xberg-io/alef/issues/1104) follow-up).

## [1.27.8] - 2026-12-12

### Changed

- alef 0.135.19: a PyO3 cached getter guards `None` for an optional list or map field
  ([#1096](https://github.com/xberg-io/alef/pull/1096)); a Python `bytes` field accepts a list or anything
  `bytes()` takes ([#1097](https://github.com/xberg-io/alef/pull/1097)); the Rustler decoder and constructor seed
  an absent field from the core default
  ([#1098](https://github.com/xberg-io/alef/pull/1098)); the kotlin-android e2e stub returns the nullable
  write-back document ([#1099](https://github.com/xberg-io/alef/pull/1099)); a Ruby e2e top-level `bytes`
  argument is a binary String ([#1100](https://github.com/xberg-io/alef/pull/1100)); an Elixir struct literal
  renders IR-declared unit-enum fields as atoms
  ([#1101](https://github.com/xberg-io/alef/pull/1101)).
- alef 0.135.18 (skipped by a baseline that stayed on 0.135.17): the FFI `has_<field>` accessor reports the
  invalid handle instead of a bare sentinel
  ([#1093](https://github.com/xberg-io/alef/issues/1093)); the Go e2e stub takes the write-back DTO by pointer
  ([#1094](https://github.com/xberg-io/alef/issues/1094)); the wasm e2e app links its local package so its lock
  can refresh ([#1092](https://github.com/xberg-io/alef/issues/1092)).

## [1.27.7] - 2026-12-11

### Changed

- alef 0.135.17: the Elixir E2E generator renders a declared enum-list field as atoms, so a generated
  `%ProcessConfig{features: [...]}` reaches the NIF's `Vec<Enum>` decoder ([xberg-io/alef#1093](https://github.com/xberg-io/alef/issues/1093)).

## [1.27.6] - 2026-12-11

### Changed

- alef 0.135.16: `alef verify` runs the repo-root formatter pass only where the root's discovery reaches a path, so
  a repository that excludes `e2e/**` or `test_apps/**` no longer reports drift for files `alef all` leaves alone
  ([xberg-io/alef#1087](https://github.com/xberg-io/alef/issues/1087)).

## [1.27.5] - 2026-12-10

### Changed

- alef 0.135.15: a Java `Option<Vec<u8>>` field's accessor declares the `out_len` parameter the FFI emits, so
  the decoder no longer throws `WrongMethodTypeException` ([xberg-io/alef#1090](https://github.com/xberg-io/alef/issues/1090)),
  and `alef verify` models the repo-root formatter pass `alef all` ends with, so a formatter whose output
  depends on the working directory no longer reports drift no rerun can clear
  ([xberg-io/alef#1087](https://github.com/xberg-io/alef/issues/1087)).

## [1.27.4] - 2026-12-10

### Changed

- alef 0.135.14: a PHP positional (tuple-struct) field is exposed under its raw `_0` property name in the prop
  attribute, the stub declaration and the kwargs list, so a generated stub parses instead of declaring
  `public readonly T $0;` ([xberg-io/alef#1086](https://github.com/xberg-io/alef/issues/1086)).

## [1.27.3] - 2026-12-10

### Changed

- alef 0.135.13: a PHP structural newtype (a one-field tuple struct) gets a valid constructor parameter name
  instead of `0: &Child`, so the generated extension crate compiles ([xberg-io/alef#1082](https://github.com/xberg-io/alef/issues/1082)).

## [1.27.2] - 2026-12-10

### Changed

- alef 0.135.12: a `Vec<u8>` map value decodes at every nesting depth, an optional Go map result is assigned by
  value, the Python, Ruby, WASM, PHP, Go, Java and C# bindings stop copying getter results, config trees and
  result JSON, a WASM constructor moves an optional field out of the copy-on-write mirror instead of through the
  wrapper's `Deref`, and three consumer compile breaks are fixed: the Elixir batch list decode formats a
  `rustler::Error` with `Debug`, a PyO3 optional host-param field is mapped over its `Option`, and a
  `bytes::Bytes` field passes through `Vec<u8>` at the leaf. PHP view-cache initializers follow field
  declaration order, so regeneration is deterministic, and a host-facing struct helper no longer appends a needless `Default` trailer.

## [1.27.0] - 2026-12-09

### Changed

- node 26.15.0, pnpm 12.28.0, uv 0.13.13, maven 3.10.2, ruby 4.0.10, dotnet 11.0.101, sccache 0.21.0,
  cargo-deny 0.22.3, cargo-llvm-cov 0.9.4, gh 2.106.1, helm 4.3.3 and aws-cli 2.43.4.

## [1.26.0] - 2026-12-09

### Changed

- alef 0.135.5: Rustler and magnus deref-clone (or lock-clone) an `Arc<T>` tagged-enum field; PyO3 binds `bytes`
  arguments through a borrowed wrapper; and FFI, Go and Java decode a named result byte field by field instead of
  crossing one whole-result JSON.
- poly 0.38.0, adrlint 0.5.4, node 26.14.0, pnpm 12.25.1, gradle 9.9.3, rust 1.100.1, cargo-deny 0.22.2,
  opentofu 1.13.11 and aws-cli 2.42.7.

## [1.25.0] - 2026-12-03

### Changed

- alef 0.133.1: the generated Go `cmd/setup` strips terminal escape sequences and control bytes from
  `native-static-libs.txt` before building `#cgo LDFLAGS`, so a binding builds against an archive whose recorded
  linker flags end in a color reset (liter-llm 2.8.0 shipped such archives on every platform). `alef publish build`
  records clean flags as well.

## [1.24.1] - 2026-11-27

### Fixed

- The `deps-refresh` task set's `deps update python` runs `uv sync --upgrade --prerelease disallow`: uv 0.13 rejects
  the `--upgrade-package "*"` glob and the `--no-prerelease` flag, so the Python refresh failed and stopped the task.

## [1.24.0] - 2026-11-27

### Changed

- alef 0.132.8: the generated binding crates get macOS `dynamic_lookup` from their own `build.rs` instead of a
  workspace-wide `.cargo/config.toml` rustflag.

## [1.23.0] - 2026-11-27

### Changed

- alef 0.132.7, cargo-deny 0.22.1, sccache 0.20.1, cargo-llvm-cov 0.9.2, cargo-sort 2.1.5, pnpm 12.23.0, uv 0.13.10,
  gradle 9.9.2, gh 2.106.0, kubectl 1.36.7, opentofu 1.13.10 and aws-cli 2.42.4.

## [1.22.0] - 2026-11-19

### Changed

- alef 0.131.0: generated `poly.toml` files use the poly v2 schema, existing v1 files are converted in place, and
  `[workspace.poly]` gains `skif`, `tsrs` and `harper` settings.
- Renovate keeps java on the 25 LTS line and rejects Adoptium respin numbers (`+10000000N`) without a trailing
  `.LTS`, which the 1.21.0 rule let through as `27.0.1+100000004`.

## [1.21.0] - 2026-11-19

### Changed

- poly 0.36.1: clang-format stays on C, C++ and Objective-C unless `files` opts other languages in, catalog tools
  honour `files`/`exclude`, `migrate --to-v2` converts only poly configs, and tsrs type-checks past a declared
  `@types` entry. This repository's own `mise.toml` follows.
- Renovate no longer proposes the uninstallable `temurin-25.0.5+100000002.0.LTS` Java pin, and holds ruby below 4.0.10
  until RubyInstaller ships a Windows build.

### Fixed

- `check` fails when a `pnpm-lock.yaml` records another pnpm release than the `packageManager` of the `package.json`
  beside it, which makes `pnpm install --frozen-lockfile` fail with `ERR_PNPM_FROZEN_LOCKFILE_WITH_OUTDATED_LOCKFILE`.
  `sync` moves `packageManager` but does not run pnpm, so it now lists each such lockfile with the directory to run
  `pnpm install --lockfile-only` in.

## [1.20.0] - 2026-11-19

### Changed

- poly 0.36.0. The project now lives at polylint/polylint; the `github:Goldziher/poly` key still resolves through
  GitHub's redirect and its release assets are unchanged. This repository's own `mise.toml` and `poly.lock` follow.

## [1.19.1] - 2026-11-19

### Fixed

- ruby stays on 4.0.9: RubyInstaller has no Windows build of 4.0.10 yet, so the baseline could not be locked for
  `windows-x64`.

## [1.19.0] - 2026-11-19

### Changed

- dotnet 11.0.100 (from 10.0.403), maven 3.10.1 and zig 0.17.1.
- From Renovate since 1.18.0: node 26.13.1, pnpm 12.21.0, uv 0.13.9, go 1.27.4, gradle 9.9.1, ruby 4.0.10, poly
  0.35.0, adrlint 0.5.2, alef 0.130.4, cargo-deny 0.21.0, nextest 0.9.152, cargo-machete 0.10.1, govulncheck 1.10.0,
  gh 2.105.0, helm 4.3.2, k6 2.4.0 and aws-cli 2.41.1.
- This repository's own `mise.toml` follows node 26.13.1 and poly 0.35.0; `poly.lock` replaces `poly-hooks.lock`, and
  the CI Renovate config validator moves to 44.252.8.

### Fixed

- java stays on `temurin-25.0.5+8.0.LTS`: Renovate's `temurin-25.0.5+100000002.0.LTS` is not a version mise can
  install.

kubectl stays on 1.36 while the staging GKE control plane is on 1.35.

## [1.18.0] - 2026-11-13

### Changed

- Update the Rust baseline to 1.100.0.

## [1.17.0] - 2026-11-10

### Changed

- poly 0.34.2, adrlint 0.5.0, alef 0.129.1, gradle 9.9.0, yq 4.54.3 and aws-cli 2.39.7 (Renovate). This repository's
  own `mise.toml` follows the new poly pin, as the drift check requires.

## [1.16.0] - 2026-11-06

### Added

- Go CI tools in the baseline: `golangci-lint` 2.15.0, `go:golang.org/x/vuln/cmd/govulncheck` 1.9.0 and
  `go:github.com/google/go-licenses/v2` 2.0.1, as the org Go rule requires them in CI.

## [1.15.1] - 2026-11-06

### Changed

- alef 0.127.1: generated Package.swift defaults to macOS 15, and alef's format gates work with poly 0.33.
- poly 0.33.1 (Renovate). This repository follows its own baseline again: its `mise.toml` pinned poly 0.32.5
  while the Renovate lock update recorded 0.33.1, which failed CI.

### Fixed

- The `lint-format` task set's `format:check` runs `poly fmt .`: poly 0.33 removed `--check` (the dry run is the
  default and exits 1 when a file would change), so the shared task failed in every repository on the 0.33 baseline.

## [1.15.0] - 2026-11-06

### Changed

- `[platforms] min_macos_version = "15.0"` (was `26.0`): macOS 15 is the minimum for every macOS artifact, the oldest
  macOS Apple still supports. It moves when Apple drops a release.

## [1.14.3] - 2026-11-05

### Fixed

- poly is pinned as `0.32.5` again: the Renovate baseline update in 1.14.2 wrote `v0.32.5`, unlike every other pin.
  Renovate now strips a leading `v` from GitHub release tags.

### Changed

- cargo-zigbuild 0.24.1, OpenTofu 1.13.8, aws-cli 2.39.4 (Renovate, shipped in 1.14.2).

## [1.14.2] - 2026-11-05

### Changed

- alef 0.124.2: generated Dart e2e tests compare `u64` streaming-chunk fields as `BigInt`.

## [1.14.1] - 2026-11-05

### Changed

- alef 0.124.1: generated Dart bindings no longer cast primitives to their own type, which failed `clippy -D warnings`.

## [1.14.0] - 2026-11-04

### Added

- `[platforms] min_macos_version = "26.0"` in `baseline.toml`: one macOS minimum for every repository, in alef's
  `min_macos_version` name and form. `check` and `sync` reject an unknown `[platforms]` key or a value that is not
  `<major>.<minor>` (#11).

### Changed

- alef 0.124.0 (generated Python packages now require Python 3.11, from alef 0.117.0; private-field accessors keep
  their values in every binding), uv 0.13.7.
- poly 0.32.5: git hooks resolve the mise-pinned poly without shell activation, and Windows hook source checks keep
  their quoting.

## [1.13.2] - 2026-11-01

### Changed

- alef 0.115.13: Zig bool C ABI, extendr primitive bridge parameters, AGP 9 `copyHostJni` ordering.

## [1.13.1] - 2026-11-01

### Added

- `file_overrides` in `toolchains.toml` exempts a version file, such as a nested MSRV `rust-toolchain.toml`, from
  `sync` and `check`, with a reason.

### Changed

- poly 0.32.2: Windows hook commands keep their argument quoting.

### Fixed

- `check` reports, and `sync` moves, a baseline tool's version pinned in a mise.toml task's `tools`.
- `sync` recomputes a `packageManager` `+sha512.<hex>` suffix for the new pnpm release instead of dropping it.

## [1.13.0] - 2026-11-01

### Added

- gh-actions-updater 0.4.0: `--lint-pins`, the major-pin hooks and the npm channel.

### Changed

- node 26.13.0, pnpm 12.16.1, python 3.15.2, ruby 4.0.9.
- poly 0.32.1, alef 0.115.12, wasm-pack 0.15.1, kubectl 1.36.6, aws-cli 2.39.3.
- Renovate no longer updates GitHub Actions refs; gh-actions-updater owns them (org ADR-0008, ADR-0019).
- Renovate moves task-set node pins in the same pull request as the baseline.

## [1.12.4] - 2026-11-01

### Fixed

- Honor reasoned overrides for tools pinned only in Dockerfiles or version files (#7).
- Continue rejecting unused overrides, missing reasons and mismatched tool versions.

Tool versions and task sets are unchanged from 1.12.3.
