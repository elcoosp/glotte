# glotte — roadmap

| Milestone | Theme | Task list |
|---|---|---|
| M0 | Foundations: locale + plural + num + pipeline (3+ locales) | [m0.md](milestones/m0.md) |
| M1 | Date + relative + list + tooling v1 | [m1.md](milestones/m1.md) |
| M2 | MessageFormat 2: compile-and-check + render | [m2.md](milestones/m2.md) |
| M3 | Collation: UCA + sortkeys | [m3.md](milestones/m3.md) |
| M4 | Polish & extension | [m4.md](milestones/m4.md) |

## M0 — Foundations: locale + plural + num + pipeline (5 locales)

- `glotte.locale`: parse / canonicalize / chain / match Accept-Language (baked alias + likely-subtags tables).
- `glotte.plural`: cardinal + ordinal, packed rules, double oracle.
- `glotte.num`: decimal / grouping / percent + numbering-system LUT; `i64`/`u64`/decimal fast paths.
- `glotte.gen`: pinned CLDR → `glotte.data`, byte report, locale/domain selection.
- Conformance harness + first corpora (plural fixtures), 1 bench + budget wrappers.
- Locales: **en, fr, ar** (complex plurals + RTL) + **ja** (no plural distinction) + **ru** (few/many).
- **Exit**: ICU4X plural fixtures green on the chosen locales; number goldens vs ICU; bench baseline
  saved; byte ratchet in place; `blood check && blood lint` clean, lexicon on.

## M1 — Date + relative + list + tooling v1

- `glotte.date`: styles + skeletons (build-time resolution), relatives, dayPeriods, time zones via pkg/time; ISO-only.
- `glotte.list`: and / or / unit.
- `glotte check` / `extract` / `fmt` (pkg/syntax lexer, Lingui merge, formatjs rules).
- **Exit**: date/relative/list goldens vs ICU; extract dogfooded on real `.blood` sources; check
  rejects invalid catalogues (counter-example corpus); date/list bench added.

## M2 — msg: MF2 compile-and-check

- Canonical MF2 parser (lossless CST) + data model + lowering to baked plans + zero-alloc render.
- Official MF2 suite green on the stable subset; `render_diag` for `expErrors`.
- `glotte.gen import --from mf1|fluent|po` (one-shot converters).
- **Exit**: MF2 stable conformance green; `@budget(max_heap_allocs: 0)` on render; messages-rendered/s
  bench; check validates catalogue plurals at build time.

## M3 — collate: UCA + sortkeys

- DUCET + root + requested tailorings, strength/alternate/caseFirst, incremental compare + sort_key sink.
- `CollationTest_CLDR_*` (short then full) replayed on every commit.
- **Exit**: collation corpus green; 0 alloc compare/sort_key; sortkeys/s bench; full dogfood.

## M4 — polish & extension

- Units/currency display names, date intervals, display names, `-u-kn-` numeric ordering,
  non-Gregorian calendars (separate marker), `glotte lsp`, import-graph extraction, wider locales,
  wasm size verification, refined data ratchet.
