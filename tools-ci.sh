#!/bin/sh
set -eu
export PATH="$HOME/.blood/bin:$PATH"
cd "$(dirname "$0")"
blood check
blood lint
blood test
