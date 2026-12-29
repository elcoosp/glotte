---
title: "glotte.cli"
description: "Public API of glotte.cli."
type: reference
sidebar:
  order: 101
---
Public API of the `glotte.cli` package.

Source: [`glotte.cli/`](https://github.com/elcoosp/glotte/tree/main/glotte.cli)

## Types

### `CheckArgs`

```blood
pub struct CheckArgs { … }
```

`glotte check [--locale L] [--source SRC] CATALOGUE...`

*Source: `glotte.cli/args.blood:5`*

### `DebugArgs`

```blood
pub struct DebugArgs { … }
```

`glotte debug --locale L --key K [--number N | --decimal D | --ordinal]`

*Source: `glotte.cli/args.blood:45`*

### `ExtractArgs`

```blood
pub struct ExtractArgs { … }
```

`glotte extract [--locale L] [--out FILE] [--graph] SOURCE...`

*Source: `glotte.cli/args.blood:16`*

### `FmtArgs`

```blood
pub struct FmtArgs { … }
```

`glotte fmt [--write] CATALOGUE...`

*Source: `glotte.cli/args.blood:36`*

### `LspArgs`

```blood
pub struct LspArgs { … }
```

`glotte lsp [--root DIR]`

*Source: `glotte.cli/args.blood:29`*

### `LspCatalogue`

```blood
pub struct LspCatalogue { … }
```

*Source: `glotte.cli/lsp.blood:22`*

### `LspState`

```blood
pub struct LspState { … }
```

*Source: `glotte.cli/lsp.blood:27`*

### `PseudoArgs`

```blood
pub struct PseudoArgs { … }
```

`glotte pseudo [--locale L] CATALOGUE...`

*Source: `glotte.cli/args.blood:62`*

## Functions

### `category_names`

```blood
pub fn category_names(mask: u32) -> str { … }
```

*Source: `glotte.cli/lsp.blood:245`*

### `completion_result`

```blood
pub fn completion_result(st: LspState) -> str { … }
```

*Source: `glotte.cli/lsp.blood:344`*

### `diag_kind`

```blood
pub fn diag_kind(code: str) -> str { … }
```

*Source: `glotte.cli/diag.blood:5`*

### `diag_severity`

```blood
pub fn diag_severity(code: str) -> thrombin.Severity { … }
```

*Source: `glotte.cli/diag.blood:20`*

### `emit`

```blood
pub fn emit(file: str, code: str, detail: str, help: str) needs { … }
```

Emit one diagnostic line to stderr through thrombin's Compact handler.

*Source: `glotte.cli/diag.blood:28`*

### `ext`

```blood
pub fn ext(name: str) -> aorte.Ext { … }
```

Shared aorte metadata for every glotte subcommand.

*Source: `glotte.cli/args.blood:70`*

### `find_key_at`

```blood
pub fn find_key_at(st: LspState, uri: str, line: u64, col: u64) -> str { … }
```

*Source: `glotte.cli/lsp.blood:227`*

### `frame`

```blood
pub fn frame(body: str) -> str { … }
```

*Source: `glotte.cli/lsp.blood:471`*

### `handle_request`

```blood
pub fn handle_request(req: str, mut st: LspState) -> Option<str> { … }
```

Dispatch one JSON-RPC request body; `None` means the message needs no reply.

*Source: `glotte.cli/lsp.blood:463`*

### `has_key`

```blood
pub fn has_key(st: LspState, key: str) -> bool { … }
```

*Source: `glotte.cli/lsp.blood:196`*

### `hover_from_text`

```blood
pub fn hover_from_text(text: str, key: str) -> Option<str> { … }
```

*Source: `glotte.cli/lsp.blood:301`*

### `hover_result`

```blood
pub fn hover_result(st: LspState, key: str) -> str { … }
```

*Source: `glotte.cli/lsp.blood:315`*

### `hover_result_for`

```blood
pub fn hover_result_for(st: LspState, uri: str, key: str) -> str { … }
```

*Source: `glotte.cli/lsp.blood:328`*

### `json_str`

```blood
pub fn json_str(s: str) -> str { … }
```

*Source: `glotte.cli/lsp.blood:82`*

### `load_workspace`

```blood
pub fn load_workspace(root: str, mut st: LspState) needs { … }
```

Load `i18n/*.mf2` under `root` and collect their message keys.

*Source: `glotte.cli/lsp.blood:57`*

### `LspState.new`

```blood
pub fn LspState.new(root: str) -> LspState { … }
```

*Source: `glotte.cli/lsp.blood:36`*

### `main`

```blood
pub fn main() -> u8 needs { … }
```

*Source: `glotte.cli/main.blood:7`*

### `run`

```blood
pub fn run(args: glotte.cli.CheckArgs) -> u8 needs { … }
```

*Source: `glotte.cli/check.blood:92`*

### `run`

```blood
pub fn run(args: glotte.cli.DebugArgs) -> u8 needs { … }
```

*Source: `glotte.cli/debug.blood:80`*

### `run`

```blood
pub fn run(args: glotte.cli.ExtractArgs) -> u8 needs { … }
```

*Source: `glotte.cli/extract.blood:174`*

### `run`

```blood
pub fn run(args: glotte.cli.FmtArgs) -> u8 needs { … }
```

*Source: `glotte.cli/fmt.blood:29`*

### `run`

```blood
pub fn run(args: glotte.cli.LspArgs) -> u8 needs { … }
```

*Source: `glotte.cli/lsp.blood:552`*

### `run`

```blood
pub fn run(args: glotte.cli.PseudoArgs) -> u8 needs { … }
```

*Source: `glotte.cli/pseudo.blood:109`*

### `take_frame`

```blood
pub fn take_frame(text: str) -> Option<(str, str)> { … }
```

*Source: `glotte.cli/lsp.blood:475`*
