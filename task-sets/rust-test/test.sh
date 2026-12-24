#!/usr/bin/env bash
# Rust tests with nextest, then doctests.
#
# RUST_TEST_ARGS: cargo selection for both runs, split on whitespace (default "--workspace"); write feature
# lists with commas. RUST_DOCTEST_ARGS replaces it for doctests when it holds flags `cargo test` rejects.
# RUST_DOCTESTS=false skips them: `cargo test --doc` fails when no selected package has a library target.
# Arguments to the task go to nextest only. NEXTEST_PROFILE=ci selects the CI profile.
set -euo pipefail

test_args="${RUST_TEST_ARGS:---workspace}"
read -r -a nextest_selection <<<"$test_args"
read -r -a doctest_selection <<<"${RUST_DOCTEST_ARGS:-$test_args}"
shared_config="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)/nextest.toml"

# A tool config ranks below the repository's .config/nextest.toml, so a repository can override any setting.
cargo nextest run --tool-config-file "org:$shared_config" "${nextest_selection[@]}" "$@"
case "${RUST_DOCTESTS:-true}" in
  true) cargo test --doc "${doctest_selection[@]}" ;;
  false) echo "doctests skipped (RUST_DOCTESTS=false)" ;;
  *)
    echo "RUST_DOCTESTS must be true or false, not '$RUST_DOCTESTS'" >&2
    exit 2
    ;;
esac
