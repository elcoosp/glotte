---
title: "Usage"
description: "Locale, numbers and plurals blood let loc = glotte.locale.parse(\"de-AT\") ??"
type: how-to
sidebar:
  order: 4
---
### Locale, numbers and plurals

```blood
let loc = glotte.locale.parse("de-AT") ?? glotte.locale.root()
let rtl = glotte.locale.is_rtl(glotte.locale.parse("he") ?? glotte.locale.root())

let out: std.bytes.Bytes = std.bytes.Bytes.with_capacity(64)
let d = decimal.Decimal.parse("1234567.89") ?? decimal.Decimal.ZERO
glotte.num.format(d, loc, glotte.num.NumberOptions { min_fraction: 2, max_fraction: 2 }, mut out)
glotte.num.format_currency_minor(123450i64, "EUR", loc, .Standard, mut out)
glotte.num.format_bytes(1536u64, loc, false, mut out)
```

### Dates and lists

```blood
let date = std.time.date(2026, 12, 27) ?? std.time.civil_from_days(0)
glotte.date.format(date, loc, .Long, mut out)
glotte.list.format(["a", "b", "c"], loc, .And, mut out)
```

### MessageFormat 2 and catalogues

```blood
let cat = glotte.msg.compile_catalogue(source, loc)
let errs: Vec<glotte.msg.MsgError> = []
let args: [glotte.msg.Arg] = []
glotte.msg.render_catalogue(cat, "greet", args, loc, mut out, mut errs)
```

`glotte.msg.render_html` / `render_source_html` produce XSS-safe HTML; `glotte.catalog` loads JSON catalogues, audits them and drives a `Translator` with a locale fallback chain.

### CLI

```sh
blood run glotte.cli.main -- check --locale fr messages/fr.mf2
blood run glotte.cli.main -- extract --locale en src/
blood run glotte.cli.main -- fmt --write messages/fr.mf2
blood run glotte.cli.main -- debug --locale fr-FR --number 1234.5 --catalogue messages/fr.mf2 --key greet
blood run glotte.cli.main -- pseudo messages/en.mf2
blood run glotte.cli.main -- lsp
```
