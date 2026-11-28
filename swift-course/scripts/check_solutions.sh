#!/usr/bin/env bash
# Maintainers only: prove that every exercise is solvable.
# Copies the package to a temp folder, swaps in the solutions, runs all tests.
set -euo pipefail
root="$(cd "$(dirname "$0")/.." && pwd)"
work="$(mktemp -d)"
trap 'rm -rf "$work"' EXIT
cp -R "$root/Package.swift" "$root/Sources" "$root/Tests" "$work/"
rm -f "$work/Sources/Exercises/"*.swift
cp "$root/Solutions/"*.swift "$work/Sources/Exercises/"
cd "$work"
swift test "$@"
