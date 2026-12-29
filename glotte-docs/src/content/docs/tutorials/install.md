---
title: "Install in one pass"
description: "Requires the Blood toolchain 0.0.26 (export PATH=\"$HOME/.blood/bin:$PATH\")."
type: tutorial
sidebar:
  order: 1
---
Requires the Blood toolchain 0.0.26 (`export PATH="$HOME/.blood/bin:$PATH"`).

```sh
blood run glotte.cli.main -- debug --locale fr-FR --number 1234.5
```

```text
locale: fr-FR
canonical: fr-FR
fallback chain: fr-FR -> fr -> root
cldr: 45
operands: i=1234 v=1 w=1 f=5 t=5 e=0
category (cardinal): other
categories (cardinal): one, many, other
```

Add the workspace packages to your project (`glotte`, `glotte.data`; see [workspace.blood](https://github.com/elcoosp/glotte/blob/main/workspace.blood)), then:

```blood
let loc = glotte.locale.parse("fr-CA") ?? glotte.locale.root()
let out: std.bytes.Bytes = std.bytes.Bytes.with_capacity(64)
glotte.num.format_i64(-1_234_567i64, loc, glotte.num.NumberOptions {}, mut out)
let category = glotte.plural.category_i64(loc, 12i64, .Cardinal)
```
