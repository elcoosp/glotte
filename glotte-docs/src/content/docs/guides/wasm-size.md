---
title: "Wasm build size"
description: "The pure glotte library compiles to a WebAssembly module through the examples/wasm workspace member (wasm.main), which exercises: - glotte.num.formati64 - glotte.plural.categoryi64"
type: how-to
sidebar:
  order: 3
---
The pure `glotte` library compiles to a WebAssembly module through the
`examples/wasm` workspace member (`wasm.main`), which exercises:

- `glotte.num.format_i64`
- `glotte.plural.category_i64`
- `glotte.date.format`

## Command

```sh
export PATH="$HOME/.blood/bin:$PATH"
blood build wasm.main --target wasm32-unknown-unknown -o /tmp/glotte_wasm.wasm
```

The `examples/wasm` package uses `caps: []` and its only dependency is the pure
`glotte` package.

## Result

| Build | Output | Size | Notes |
|---|---|---|---|
| default | `/tmp/glotte_wasm.wasm` | 105,473 bytes | `WebAssembly (wasm) binary module version 0x1 (MVP)` |
| `--release` | `/tmp/glotte_wasm_release.wasm` | 105,473 bytes | same size as the default build |

SHA-256 of the built module:

```text
16b73fe4044f19155a3085423e74174372090b018c74e42935dba8b2da9c3844  /tmp/glotte_wasm.wasm
```

The module starts with the wasm magic bytes `00 61 73 6d 01 00 00 00`, so the
target produced a real wasm binary rather than a native executable.

## Notes

- Built with Blood `0.0.25` on macOS arm64.
- The native test suite for the example passes (`blood test examples/wasm/main.blood`).
- The size includes the numeric, plural and date data tables reached by the
  example; it is not the output of a wasm-opt pass.
