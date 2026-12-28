# glotte

`glotte` is a CLDR/Unicode internationalization library for the Blood language (toolchain 0.0.25).

- **Locale** negotiation (`glotte.locale`)
- **Numbers** (`glotte.num`) and **plural rules** (`glotte.plural`)
- **Dates** (`glotte.date`) and **lists** (`glotte.list`)
- **MessageFormat 2** (`glotte.msg`) compiled to baked plans, 462/462 official suite
- **Collation** (`glotte.collate`, UCA/Ducet) with zero-alloc compare and sort keys
- **Rich text**: XSS-safe MF2 HTML rendering + message part spans (`glotte.msg.render_html` / `render_parts`)
- **Catalogues**: JSON catalogue loader, audit, Translator handle (`glotte.catalog`)
- **50 locales**: en, fr, ar, ja, ru, de, es, it, pt, zh, ko, hi, pl, tr, id, nl, sv, da, fi, nb,
  is, uk, cs, sk, hu, ro, bg, el, hr, sr, sl, lt, lv, et, he, fa, ur, vi, th, ms, fil, bn, ta,
  ca, cy, af, sq, kk, hy, sw
- **RTL, RFC 4647 lookup/filter, POSIX env detection** in `glotte.locale`
- **Currency minor units + accounting style, SI/IEC byte units** in `glotte.num`

All data is baked at build time by `glotte.gen` into `glotte.data`; the runtime never parses
CLDR, JSON, or message source. The core package is pure (`caps: []`, no `needs`), so it behaves
identically native, VM, and wasm.

## Workspace layout

```
workspace.blood        workspace manifest (Blood toolchain 0.0.25)
glotte/                runtime library (pure, caps: [])
glotte.data/           generated tables (baked by glotte.gen)
glotte.gen/            build-time CLDR -> glotte.data generator
glotte.cli/            aorte-based check / extract / fmt / debug / pseudo tooling
fixtures/              vendored conformance corpora (Unicode License V3)
data/cldr/             vendored CLDR JSON + UCA allkeys (Unicode License V3)
docs/                  architecture, roadmap, milestone task lists
bench/                 saved benchmark baseline
```

## Quick start

```sh
export PATH="$HOME/.blood/bin:$PATH"
blood check && blood lint && blood test
```

```blood
let loc = glotte.locale.parse("fr-CA") ?? glotte.locale.root()
let out: std.bytes.Bytes = std.bytes.Bytes.with_capacity(64)
glotte.num.format_i64(-1_234_567i64, loc, glotte.num.NumberOptions {}, mut out)

let cat = glotte.plural.category_i64(loc, 12i64, .Cardinal)
let date = std.time.date(2026, 12, 27) ?? std.time.civil_from_days(0)
glotte.date.format(date, loc, glotte.date.DateStyle.Long, mut out)
```

MessageFormat 2:

```blood
let cat = glotte.msg.compile_catalogue(source, loc)
let errs: Vec<glotte.msg.MsgError> = []
let args: [glotte.msg.Arg] = []
glotte.msg.render_catalogue(cat, "greet", args, loc, mut out, mut errs)
```

## CLI

```sh
blood run glotte.cli.main -- check --locale fr messages/fr.mf2
blood run glotte.cli.main -- extract --locale en src/
blood run glotte.cli.main -- fmt --write messages/fr.mf2
blood run glotte.cli.main -- debug --locale fr-FR --number 1234.5 --catalogue messages/fr.mf2 --key greet
blood run glotte.cli.main -- pseudo messages/en.mf2
blood run glotte.cli.main -- lsp
```

## Conformance

| Domain | Corpus | Result |
|---|---|---|
| MF2 messages | official JSON suite (incl. bidi, u-options, functions) | 462/462 |
| MF2 parse round-trip | every parseable suite source | 326/326 |
| Plurals | ICU4X `categories` / `operands` / `rules` + double oracle | green |
| Collation | `CollationTest_CLDR_{SHIFTED,NON_IGNORABLE}_SHORT` | 0 inversions (210155 comparisons each) |
| Locale | ICU4X `canonicalize`, invalid tags, likely subtags, chains | green |
| Test suite | `blood test` (all workspace tests) | 257/257 |

## Docs

- [Architecture](docs/architecture.md)
- [Roadmap](docs/roadmap.md)
- Milestones: [M0](docs/milestones/m0.md) · [M1](docs/milestones/m1.md) · [M2](docs/milestones/m2.md) · [M3](docs/milestones/m3.md) · [M4](docs/milestones/m4.md)
- [Integrations](docs/integrations.md) — aorte CLI, bsx, thrombin, clot
- [Status](STATUS.md) — current gate state and ratchet
- [Claims](CLAIMS.md) — every claim with where it is checked
- [Changelog](CHANGELOG.md)

## License

MIT OR Apache-2.0. Vendored Unicode data is under the Unicode License V3
(`UNICODE-LICENSE.txt`).
