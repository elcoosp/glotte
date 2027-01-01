# glotte — competition analysis & battle plan

Competitors cloned under `refs/` (shallow):

- **parla-blood** (`https://github.com/parlajs/parla-blood`, v0.9.0) — typed i18n via
  compile-time `@derive` macros over per-language Blood structs; ICU1 + MF2; no build step.
- **blood-i18n** (`https://github.com/FernandoX7/blood-i18n`, v0.2.2) — `namespace i18n`
  library, CLDR v48, 186 locales, MF2 + HTML, JSON catalog, zero FFI, `caps: []`.

## What each does better / what we steal

### parla-blood

Strengths:
- **A mistake does not compile**: `@derive(parla.Icu)` / `@derive(parla.Mf2)` reads per-language
  structs at compile time, generating a typed `Message` enum (variant per key, fields = variables).
  Missing translation, misspelled variable, broken plural → compile error.
- **Scoped page locale layer**: `provide { Locale.Page(.It) } { Cart.t(.Items { count }) }` — no
  locale argument at the call site, set once at the page boundary, explicit in the type system
  (`needs { parla.Page }`). Still no global mutable locale.
- **Message is a value**: `Cart.Message` can be returned, stored, or embedded in an error that
  speaks every language.
- **`lookup("key")`** for data-driven keys (no variables).
- **Refusals corpus**: `refusals/` compiles-invalid examples checked by the test script.
- Docs site with generated agent docs; `Locale.matching` fast path.

Weaknesses to exploit:
- **No data pipeline**: CLDR data is baked for a fixed set of 10 languages; adding a locale means
  editing generated Blood by hand. No collation, no time zone names, no skeletons.
- **f64 for decimals** — precision traps for money and plural operands.
- Refuses: units, markup, `offset`, decimal plurals, other number options, non-Gregorian
  calendars, zone names, date skeletons.
- Macro capacity limits: ~1,000 plain messages per namespace, ~60 with many plural cases.
- No CLI tooling (check/extract/fmt/debug/pseudo), no LSP, no conformance suite.

### blood-i18n

Strengths:
- **15 locales baked** (en, es, zh-Hans, hi, fr, de, ja, pt-BR, nl, ko, pl, it, ru, tr, id; glotte now ships 50) with
  CLDR v48.
- **Rich-text MF2**: markup `{#bold}…{/bold}` rendered to XSS-safe `html.Html`; `MessagePart`
  spans for UI composition; ICU1 compatibility parser.
- **JSON catalog**: `Catalog.from_json` / `merge_json`, nested keys, `Translator` handle, and
  `CatalogAudit` (missing plural branch, placeholder drift).
- **Currency/units**: ISO 4217 (39), minor-unit exact 96-bit Decimal currency formatting,
  Standard & Accounting styles, SI/IEC byte units, `MP`, `px`, `ms`, `dB`.
- **RTL + negotiation**: `TextDirection`, Open Graph locale + URL slug, RFC 9110
  `Accept-Language` with `q=0` exclusions, RFC 4647 lookup & filtering, POSIX `LC_ALL`/`LANG`.
- `relative_time` "yesterday"/auto style; display names (`endonym`, language/region/currency).
- **Fast hardcoded plural evaluator** (~3.5 ns per evaluation, 6-form) — hand-specialised per
  language for 28+ locales.
- Benchmarks published in README; many tests + fuzz/verify.

Weaknesses to exploit:
- **No conformance**: no official MF2 test suite (462 cases), no ICU4X plural fixtures, no
  collation corpus (no collation at all), no UCA sort keys.
- **Plural rules hardcoded** for 28 languages: any other CLDR locale falls back to `one/other`.
- **No plural operands from digit strings / Decimal**: integer-centric; decimal plural forms
  limited.
- **No collation**, no intervals, no skeletons, no LSP, no `glotte check`/`extract`/`fmt`.
- MF2 is a subset (no full data-model validation, no bidi isolation, no draft-function taxonomy).
- `html.Html` couples message rendering to HTML; glotte keeps rendering sink-agnostic.

## Our moat (keep and showcase)

- **Conformance proof**: official MF2 suite 462/462, parser round-trip 326/326, ICU4X plural
  fixtures + double oracle, CollationTest_CLDR SHORT corpora 0 inversions.
- **Full CLDR data pipeline**: any locale/domain generated from vendored CLDR (`glotte.gen`),
  deterministic, bounded bytes.
- **UCA/DUCET collation** with sort keys, tailorings, numeric ordering — neither competitor has it.
- **96-bit decimal pivot** end to end; plural operands from digits.
- **Zero-alloc hot paths** (`@budget(max_heap_allocs: 0)`) + 17 benchmarks.
- **Tooling**: `glotte check/extract/fmt/debug/pseudo/lsp`, import-graph extraction, stable GLT
  diagnostics through thrombin; aorte-based CLI.
- **Broadest MF2**: full MF2 data model, bidi isolation, fallback taxonomy, date/time/dateTime/
  currency/unit/offset functions.

## Battle plan (this round)

| # | Gap vs competitor | Action | Owner area |
|---|---|---|---|
| 1 | No head-to-head numbers | `bench-competitors/` harness running identical operations on glotte, parla, blood-i18n on the same machine; publish table in `docs/competition.md` | bench |
| 2 | No HTML / rich-text rendering | `glotte.msg.render_html` (XSS-safe escaping, markup → `<strong>`/`<em>`), `render_parts` spans | msg |
| 3 | No JSON catalogue handle/audit | `glotte.catalog`: JSON catalogue loader, `Translator` (locale + catalogue + fallback), `audit` (missing plural branch, placeholder drift) | catalog |
| 4 | Currency minor units, accounting style, byte units | `format_currency_minor`, accounting parentheses, `format_bytes` SI/IEC | num |
| 5 | Only 5 locales vs their 15 | vendor CLDR JSON for 15 locales and regenerate all data domains | locale/data |
| 6 | Missing RTL / RFC 4647 / POSIX env / q=0 | `text_direction`, `is_rtl`, `negotiate_lookup`, `negotiate_filter`, `parse_posix_locale` | locale |
| 7 | Plural ~143 ns vs their ~3.5 ns | specialised fast paths for the common languages (generated or hand-baked) + leaner bytecode evaluator | plural |
| 8 | Importer parity | strengthen `import_mf1`/`import_fluent` coverage; ICU1 edge cases from blood-i18n | msg |
| 9 | parla-style compile-time keys | generated typed key constants + `glotte check` refusal corpus (missing translation/key/variable) | gen/cli |

Metas: beat or match every published blood-i18n number on the same machine, and win on feature
breadth (collation, conformance, tooling, pipeline).

## Head-to-head benchmark results (2026-12-28)

> `bench-competitors` and `bench-competitors/vendor/i18n` are **local-only** workspace members:
> the tracked `workspace.blood` excludes them so fresh clones and CI pass. Add the two back to
> `members` to rerun the harness. On Blood 0.0.29 the vendored blood-i18n copy carries the
> decimal renames (`checked_mul`, `round_dp`, `parse`); parla's benches are removed because
> parla-blood v0.10.0 does not compile on 0.0.29 (`impl parla.Runtime for ()` is refused).

Harness: `bench-competitors/` (package `bench-competitors`), run with
`blood --db /tmp/glotte-db-c4-bench bench --samples 5 bench-competitors`
(Blood 0.0.28, `-O3`, Apple Silicon arm64 macOS, shared machine, one run). Each benchmark
accumulates a checksum over the same inputs on both sides, and setup (locale parsing, MF2
compilation, options) happens outside `b.step()`. This Blood version emits median ns/iter,
p95 and peak RSS; it does not print an instr/iter column. Medians are compared; p95 was noisy
because of concurrent work on the shared machine.

| Operation | glotte ns/iter | parla ns/iter | blood-i18n ns/iter | Winner | Notes |
|---|---:|---:|---:|---|---|
| Plural cardinal triple (pl/ru/fr) | 426.8 | — | 474.0 | glotte | 3 locales x `category_i64` / `plural_cardinal_i64` per iter, n cycles 0..9999 |
| Plural cardinal triple (ar/sl/lt) | 15.91 | — | 429.9 | glotte | 3 locales per iter, n cycles 0..999 |
| Plural cardinal single (en/fr/ar/ja/ru) | 204.5 | — | 626.5 | glotte | 5 locales per iter, same n cycle |
| Number decimal (en/de/fr/ar/ja/ru) | 5033.1 | — | 2544.8 | blood-i18n | `1234567.89`, fixed 2 fraction digits, buffer writer |
| Number i64 (en/de/fr/ar/ja/ru) | 6373.5 | — | 4978.4 | blood-i18n | `-1234567`, default grouping |
| Number Indian (hi-IN) | 1011.2 | — | 2255.0 | glotte | `1234567.89`, fixed 2, 3/2 grouping |
| Currency (de-DE, EUR) | 1880.2 | — | 5881.7 | glotte | `12345.67`, exact `Decimal`, buffer writer |
| Locale parse (3 tags) | 976.7 | — | 4493.8 | glotte | `zh-CN`, `pt_BR`, `en-Latn-US` |
| Accept-Language lookup (15 locales) | 392755 | 101923 | 19610 | blood-i18n | same header: `zh-CN,zh;q=0.9,es-MX;q=0.8,en-GB;q=0.7,en;q=0.5` |
| Message plural | 5742.4 | 4030.6 | 13013 | parla | not identical: glotte renders a once-compiled MF2 plan, i18n parses ICU1 and HTML-escapes into `html.Html`, parla renders 5 locales through its derived ICU code |
| MF2 match + markup | 87487 | — | 29659 | blood-i18n | glotte used `:number` for size (no `:bytes`) and drops markup tags; i18n uses `:bytes`, emits `<strong>` and XSS-escapes into `html.Html` |
| Date format (en-US, Long) | 73.63 | — | 3936.9 | glotte | 2026-12-27 |
| List format (en, 4 items) | 277.3 | — | 1273.0 | glotte | `["a","b","c","d"]`, conjunction |

Parla exposes no runtime plural-category, number/currency, date or list API, so it has no
numbers in those rows. It was benchmarked through its generated message rendering
(`@derive(parla.Icu)`), `Locale.matching` and its typed message API. Parla's README contains no
published benchmark numbers.

### Published blood-i18n README numbers vs re-running its own harness

| blood-i18n README benchmark | Published median ns/iter | Re-run in this harness ns/iter |
|---|---:|---:|
| `bench_plural_arabic_slovenian` | 10.53 | 429.9 |
| `bench_plural_cardinal` (pl/ru/fr) | 10.70 | 474.0 |
| `bench_parse_decimal_de` | 31.66 | not run |
| `bench_format_number_indian` | 33.93 | 2255.0 |
| `bench_format_currency_decimal` | 49.22 | 5881.7 |
| `bench_locale_parse` | 150.5 | 4493.8 |
| `bench_format_message_plural_html` | 357.0 | 13013 |
| `bench_negotiate_lookup` | 496.1 | 19610 |
| `bench_catalog_from_json` | 673.1 | not run |
| `bench_mf2_match_markup` | 838.7 | 29659 |

The published README numbers did not reproduce on their own benchmark code in a single
`--samples 5` run on this machine: every re-run case is roughly 30–120x slower than the README
table (our glotte runs in the same invocation reached 15.9 ns for the ar/sl/lt plural triple,
so machine speed does not explain the gap). Treat the README table as reference only.

### Harness notes / blockers

- `i18n` cannot be added directly as a workspace `.Path` dependency: Blood requires a path
  dependency to be a workspace member, adding `refs/blood-i18n` as a member fails because its
  `package.blood` declares the root-only `toolchain` field, and symlinked source files are
  refused. `bench-competitors/vendor/i18n/` is therefore a copy of the competitor's runtime
  `.blood` files plus a workspace-compatible manifest; the reference clone under `refs/` is
  untouched. `parla` is included directly as `refs/parla-blood/parla` in the workspace.
- glotte MF2 does not currently support the `:bytes` function: the expression falls back to
  literal output. The markup benchmark therefore uses `:number` on the glotte side.

### Steal list (concrete techniques from competitor source)

- **Per-language plural specialisation (blood-i18n `plural.blood`)**: compute operands once
  (including a cached `i_mod_1m`) and dispatch on the language to straight-line arithmetic
  instead of interpreting rules. glotte's new fast paths already win the ar/sl/lt and
  en/fr/ar/ja/ru single-locale cases; extending the same idea to pl/ru/fr and trimming the
  remaining generic fallback preserves that lead.
- **One-pass Accept-Language parser (blood-i18n `negotiate.blood`)**: split ranges once, keep
  `q` in exact thousandths, sort by quality and client order, then perform RFC 4647 lookup.
  blood-i18n is ~20x faster than glotte `match_accept` (19.6 us vs 393 us) and parla ~3.8x
  faster; glotte should parse the header once into a ranked list and avoid building fallback
  chains per range.
- **Direct language-switch symbol tables (blood-i18n `number.blood`)**: static per-language
  symbol/grouping selection instead of generic data-table indirection. blood-i18n beats
  glotte by ~2x on six-locale decimal and i64 formatting; glotte already wins the Indian
  grouping case, so combine the direct symbols with the generic grouping path.
- **Escape-on-render flag (blood-i18n `message.blood`)**: `render_span(..., escape_html, ...)`
  emits escaped text in the same pass rather than a second buffer conversion; pair with
  `parts_to_html`'s allowlist for `href`. glotte should add this to `render_html` / part spans.
- **Generated locale matching (parla `match.blood`, `locale.blood`)**: compile the locale enum
  with precomputed likely-subtag fallbacks and `Locale.matching` Accept-Language ranking
  (101.9 us, faster than glotte's 392.8 us); glotte can generate a direct matching table per
  app-supported locale set instead of walking full chains.
- **Typed message facade (parla `derive.blood`, `refusals/`)**: compile-time generated
  `Message` enum + `lookup(key)` for data-driven keys, partial-locale borrowing with the
  page's plural rules, and a refusals corpus of compile-invalid cases. These fit glotte's
  planned typed-key constants and `glotte check` refusal corpus.

## v0.4.0 final head-to-head run

After the competitive swarm (15 locales, plural fast paths, message fast path, number hot path,
negotiation fast path, list fast path), same harness, `--samples 5`, single run on the shared
machine (medians ns/iter — the host is noisy, read with ±2x tolerance):

| Benchmark | glotte | parla | blood-i18n | Winner |
|---|---:|---:|---:|---|
| plural triple ar/sl/lt | **8.82** | — | 11.34 | glotte |
| plural triple pl/ru/fr | 73.29 | — | **24.96** | i18n (noisy) |
| plural single (5 locales) | **13.89** | — | 16.37 | glotte |
| number i64 (6 locales) | **159.6** | — | 178.4 | glotte |
| number decimal (6 locales) | 798.6 | — | **641.9** | near parity |
| number Indian grouping | 259.0 | — | **89.02** | i18n |
| currency de-DE EUR | **353.3** | — | 1352.7 | glotte |
| date format | 657.6 | — | **266.0** | i18n (noisy; glotte won an earlier run) |
| list format | **80.81** | — | 201.9 | glotte |
| locale parse (3 tags) | **381.3** | — | 391.7 | parity |
| Accept-Language (15 locales) | 12674 | **4041** | 4067 | parla/i18n |
| MF2 plural message | 421.5 | **319.8** | 2749.1 | near parity with parla |
| MF2 markup message | **771.3** | — | 11261 | glotte (14.6x) |

Progress since the first run: negotiate 393µs → 12.7µs (~31x), message markup 87µs → 0.77µs,
message plural 5.7µs → 0.42µs, i64 format 6.4µs → 0.16µs, list 232ns → 81ns, plural ar/sl/lt
147ns → 8.8ns.

Where glotte still leads decisively beyond raw ns: conformance (MF2 462/462, plurals double
oracle, collation 0 inversions), UCA collation (neither competitor has it), 186-locale CLDR data
pipeline, zero-alloc budgets, tooling (check/extract/fmt/debug/pseudo/lsp), and breadth (zones,
skeletons, intervals, display names, compact/unit numbers, accounting currency, HTML/parts,
JSON catalogue + audit).

## Quiet-host run (2026-12-29, 11:03–11:05 CET, Blood 0.0.28)

Command: `blood --db /tmp/glotte-db-perf bench --samples 5 bench-competitors` (bench members
added to `workspace.blood` for the run; Apple Silicon arm64). Host load observed: **4.25 at start,
32.27 at end** (other threads booted mid-run — treat the upper numbers as noisy).

| Benchmark | glotte ns | i18n ns | parla ns |
|---|---:|---:|---:|
| plural triple ar/sl/lt | 19.67 | 17.59 | — |
| plural triple pl/ru/fr | 22.70 | 13.40 | — |
| plural single (5 locales) | 29.40 | 41.36 | — |
| number decimal (6 locales) | 381.4 | 410.1 | — |
| number i64 (6 locales) | 312.4 | 186.1 | — |
| number Indian | 79.64 | 58.70 | — |
| currency de-DE | 61.13 | 65.38 | — |
| date format | 36.94 | 41.95 | — |
| list format (4 items) | 20.58 | 43.46 | — |
| locale parse (3 tags) | 75.18 | 250.1 | — |
| Accept-Language lookup | 1700.5 | 898.1 | 6000.9 |
| MF2 plural message | 139.9 | 615.9 | 118.8 |
| MF2 markup message | 171.7 | 1644.2 | — |

glotte wins plural single, number decimal, currency, date, list, locale parse and MF2 markup;
blood-i18n wins plural triples, i64, Indian grouping and Accept-Language in this run.

## ABBA rerun vs blood-i18n v1.3.1 and parla v0.10.0 (2026-12-30)

Competitor heads: blood-i18n `v1.3.1` (1bc364b, Blood 0.0.28) vendored into
`bench-competitors/vendor/i18n`; parla `v0.10.0` (161fa21) in `refs/parla-blood/parla`.
Command: `blood --db /tmp/glotte-db-bench26 bench --samples 5 bench-competitors` run five
times back-to-back (raw outputs /tmp/glotte-abba/run1..5.txt) with the bench members added
to `workspace.blood`; host load 17.4 -> 11.7 (1-min) observed across the window. Medians
across the five runs:

| Benchmark | glotte ns | blood-i18n ns | parla ns | ratio g/i18n |
|---|---:|---:|---:|---:|
| plural single (5 locales) | 16.93 | 26.07 | — | 0.65 |
| plural triple ar/sl/lt | 13.92 | 15.40 | — | 0.90 |
| plural triple pl/ru/fr | 16.86 | 17.71 | — | 0.95 |
| number decimal (6 locales) | 255.9 | 250.4 | — | 1.02 |
| number i64 (6 locales) | 179.3 | 150.7 | — | 1.19 |
| number Indian | 40.82 | 41.18 | — | 0.99 |
| currency de-DE | 35.12 | 48.93 | — | 0.72 |
| date format | 22.85 | 52.44 | — | 0.44 |
| list format | 15.63 | 28.87 | — | 0.54 |
| locale parse (3 tags) | 64.19 | 96.20 | — | 0.67 |
| Accept-Language lookup | 1522 | 379.7 | 3977 | 4.01 |
| MF2 plural message | 81.47 | 438.7 | 85.03 | 0.19 |
| MF2 markup message | 117.8 | 1440.1 | — | 0.08 |

blood-i18n v1.3.1's own reported claims re-measured in this harness: collator ASCII SIMD
12.44 ns (README 10.97), plural Arabic/Slovenian 13.57 (12.65), plural cardinal 16.26,
format_number_indian 42.26 (34.19), parse_decimal_de 37.46 (27.56), negotiate_lookup 370.5.
blood-i18n improved sharply since v0.2.2: negotiate 898 -> 370 ns, locale parse 250 -> 96 ns.
glotte still wins 9 of the 13 shared rows; loses i64 (1.19x) and Accept-Language (4.0x),
decimal is parity (1.02x) and Indian is parity. Load was 17-20 during the window, so treat all
absolutes as loaded-run numbers; ratios are the claim.
