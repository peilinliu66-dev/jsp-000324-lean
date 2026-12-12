#!/usr/bin/env bash
# SPDX-License-Identifier: Apache-2.0
# Run from a prepared Lean project. No dependency builds or Lake configuration edits.
set -euo pipefail
cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.."

if [[ -x ../lean-4.34.1-linux/bin/lean ]]; then
  export PATH="$PWD/../lean-4.34.1-linux/bin:$PATH"
fi
if [[ ! -f .lake/build/lib/lean/OAI/NumberTheory/ABC/Main.olean ]]; then
  echo "OAI.NumberTheory.ABC.Main must be built in the host project first." >&2
  exit 1
fi

out="$PWD/JSP324/.build"
mkdir -p "$out/JSP324"
project_path=$(lake env printenv LEAN_PATH)
export LEAN_PATH="$out:$project_path"
lean -j 2 -o "$out/JSP324/Luca.olean" JSP324/Luca.lean
result=$(lean -j 2 -o "$out/JSP324/Main.olean" JSP324/Main.lean) || {
  printf '%s\n' "$result" >&2
  exit 1
}
printf '%s\n' "$result"
if ! grep -Fqx "'Erdos393.erdos_393' depends on axioms: [propext, Classical.choice, Quot.sound]" <<<"$result"; then
  echo "Unexpected #print axioms output for Erdos393.erdos_393." >&2
  exit 1
fi
