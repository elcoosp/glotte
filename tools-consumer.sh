#!/bin/sh
# External-consumer gate: a fresh package must be able to depend on glotte and pass check.
# Catches capability leaks from library files (e.g. benchmarks needing the machine).
set -eu
export PATH="$HOME/.blood/bin:$PATH"
ref="${1:-v0.2.1}"
tmp="$(mktemp -d)"
cd "$tmp"
blood new consumer >/dev/null
cd consumer
blood pkg add "github:elcoosp/glotte@${ref}" --path glotte
blood check
echo "external consumer ok: glotte@${ref}"
