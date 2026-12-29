---
title: "glotte.gen"
description: "Public API of glotte.gen."
type: reference
sidebar:
  order: 104
---
Public API of the `glotte.gen` package.

Source: [`glotte.gen/`](https://github.com/elcoosp/glotte/tree/main/glotte.gen)

## Types

### `Context`

```blood
pub struct Context { … }
```

Shared generation context: where CLDR lives, where generated tables go, which locales.

*Source: `glotte.gen/context.blood:4`*

## Functions

### `exists`

```blood
pub fn exists(path: str) -> bool needs { … }
```

True when the path exists.

*Source: `glotte.gen/context.blood:28`*

### `generate`

```blood
pub fn generate(ctx: glotte.gen.Context) -> str needs { … }
```

Generate the collate tables into the data package. Returns a report line.

*Source: `glotte.gen/collate_gen.blood:1951`*

### `generate`

```blood
pub fn generate(ctx: glotte.gen.Context) -> str needs { … }
```

Generate the date tables into the data package. Returns a report line.

*Source: `glotte.gen/date_gen.blood:276`*

### `generate`

```blood
pub fn generate(ctx: glotte.gen.Context) -> str needs { … }
```

Generate the display tables into the data package. Returns a report line.

*Source: `glotte.gen/display_gen.blood:198`*

### `generate`

```blood
pub fn generate(ctx: glotte.gen.Context) -> str needs { … }
```

Generate the list tables into the data package. Returns a report line.

*Source: `glotte.gen/list_gen.blood:86`*

### `generate`

```blood
pub fn generate(ctx: glotte.gen.Context) -> str needs { … }
```

Generate the locale tables into the data package. Returns a report line.

*Source: `glotte.gen/locale_gen.blood:187`*

### `generate`

```blood
pub fn generate(ctx: glotte.gen.Context) -> str needs { … }
```

Generate the msg tables into the data package. Returns a report line.

*Source: `glotte.gen/msg_gen.blood:536`*

### `generate`

```blood
pub fn generate(ctx: glotte.gen.Context) -> str needs { … }
```

Generate the num tables into the data package. Returns a report line.

*Source: `glotte.gen/num_gen.blood:1007`*

### `generate`

```blood
pub fn generate(ctx: glotte.gen.Context) -> str needs { … }
```

Generate the plural tables into the data package. Returns a report line.

*Source: `glotte.gen/plural_gen.blood:744`*

### `main`

```blood
pub fn main() -> u8 needs { … }
```

*Source: `glotte.gen/main.blood:96`*

### `nfc_ccc`

```blood
pub fn nfc_ccc(cp: u32) -> u8 { … }
```

Canonical combining class of a code point (0 when not reordered).

*Source: `glotte.gen/msg_gen.blood:515`*

### `nfc_compose`

```blood
pub fn nfc_compose(a: u32, b: u32) -> Option<u32> { … }
```

Canonical composition of two code points, if one exists.

*Source: `glotte.gen/msg_gen.blood:493`*

### `nfc_decomp`

```blood
pub fn nfc_decomp(cp: u32) -> Option<(u32, u32)> { … }
```

Canonical decomposition of a code point as (first, second); second is 0 when absent.

*Source: `glotte.gen/msg_gen.blood:471`*

### `read_text`

```blood
pub fn read_text(path: str) -> str needs { … }
```

Read a text file or fail with the generator error set.

*Source: `glotte.gen/context.blood:18`*

### `schema_version`

```blood
pub fn schema_version() -> u64 { … }
```

Schema version for the generated message tables.

*Source: `glotte.gen/msg_gen.blood:10`*

### `write_split_data`

```blood
pub fn write_split_data(out_root: str, base: str, text: str) needs { … }
```

Write generated data as files below the scanner source limit. Extra files keep the same
namespace so declarations stay directly reachable.

*Source: `glotte.gen/context.blood:44`*

### `write_text`

```blood
pub fn write_text(path: str, text: str) needs { … }
```

Write a text file or fail with the generator error set.

*Source: `glotte.gen/context.blood:23`*
