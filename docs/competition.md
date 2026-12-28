# glotte — competition analysis & battle plan

Competitors cloned under `refs/` (shallow):

- **parla-blood** (`https://github.com/parlajs/parla-blood`, v0.9.0) — typed i18n via
  compile-time `@derive` macros over per-language Blood structs; ICU1 + MF2; no build step.
- **blood-i18n** (`https://github.com/FernandoX7/blood-i18n`, v0.2.2) — `namespace i18n`
  library, CLDR v48, 15 locales, MF2 + HTML, JSON catalog, zero FFI, `caps: []`.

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
- **15 locales baked** (en, es, zh-Hans, hi, fr, de, ja, pt-BR, nl, ko, pl, it, ru, tr, id) with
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
