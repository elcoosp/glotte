---
title: "Roadmap"
description: "| Milestone | Theme | Status | Task list | |---|---|---|---| | M0 | Foundations: locale + plural + num + pipeline | Done — 122+ tests, conformance green, bench baseline saved | m0."
type: explanation
sidebar:
  order: 2
---
| Milestone | Theme | Status | Task list |
|---|---|---|---|
| M0 | Foundations: locale + plural + num + pipeline | **Done** — 122+ tests, conformance green, bench baseline saved | [m0.md](https://github.com/elcoosp/glotte/blob/main/docs/milestones/m0.md) |
| M1 | Date + relative + list + tooling v1 | **Done** (time zones deferred: `pkg/time` needs `.Fs`) | [m1.md](https://github.com/elcoosp/glotte/blob/main/docs/milestones/m1.md) |
| M2 | MessageFormat 2: compile-and-check | **Done** — official suite 462/462 | [m2.md](https://github.com/elcoosp/glotte/blob/main/docs/milestones/m2.md) |
| M3 | Collation: UCA + sortkeys | **Done** — SHORT corpora 0 inversions | [m3.md](https://github.com/elcoosp/glotte/blob/main/docs/milestones/m3.md) |
| M4 | Polish & extension | **Done** — display names, intervals, hour cycles, zones, numeric collation, tailorings, LSP, import-graph extract, wasm size | [m4.md](https://github.com/elcoosp/glotte/blob/main/docs/milestones/m4.md) |

## M0 — Foundations: locale + plural + num + pipeline (5 locales)

- `glotte.locale`: parse / canonicalize / chain / match Accept-Language (baked alias + likely-subtags tables).
- `glotte.plural`: cardinal + ordinal, packed rules, double oracle.
- `glotte.num`: decimal / grouping / percent + numbering-system LUT; `i64`/`u64`/decimal fast paths.
- `glotte.gen`: pinned CLDR → `glotte.data`, byte report, locale/domain selection.
- Conformance harness + first corpora (plural fixtures), bench + budget wrappers.
- Locales: **en, fr, ar, ja, ru**.
- **Exit**: ICU4X plural fixtures green; number goldens; bench baseline saved; byte report
  deterministic; `blood check && blood lint && blood test` clean, lexicon on.

## M1 — Date + relative + list + tooling v1

- `glotte.date`: styles + skeletons (build-time resolution), relatives, dayPeriods, interval
  patterns, hour cycles; ISO-only calendar with explicit rejection of unsupported `-u-ca-`.
- `glotte.list`: and / or / unit across lengths.
- `glotte check` / `extract` / `fmt` / `debug` / `pseudo` (aorte-based CLI; pkg/syntax lexer).
- **Exit**: date/relative/list golden tests; extract works on real sources; check rejects invalid
  catalogues; date/list bench added.

## M2 — msg: MF2 compile-and-check

- Canonical MF2 parser (lossless CST) + data model + validator + renderer + diagnostics.
- Official MF2 suite green (462/462); parser round-trip (326/326); `render_diag` for `expErrors`.
- `glotte.msg` importers: MF1 / PO / Fluent -> message resource.
- **Exit**: conformance green; zero-alloc text render budget; messages-rendered/s bench; catalogue
  compiler + validation used at build time.

## M3 — collate: UCA + sortkeys

- DUCET + CLDR root + sv/es tailorings, strength/alternate/caseFirst, numeric ordering (`-u-kn-`),
  incremental compare + sort_key sink.
- `CollationTest_CLDR_{SHIFTED,NON_IGNORABLE}_SHORT` replayed on every commit (0 inversions).
- **Exit**: collation corpus green; 0 alloc compare/sort_key; sortkeys/s bench.

## M4 — polish & extension

- Display names (languages/regions/scripts/currencies), date intervals, hour cycles,
  numeric ordering, calendar guard.
- LSP server (`glotte lsp`: hover + key completion), import-graph extraction (`extract --graph`),
  wasm size verification (`docs/wasm-size.md`).
