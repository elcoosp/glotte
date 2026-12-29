---
title: "Claims and guarantees"
description: "Every claim below names where it is checked."
type: reference
sidebar:
  order: 1
---
Every claim below names where it is checked. A claim without a check is not made.
Ratchet: a claim is never weakened to make a gate pass; counts only move up.

| Claim | Where | Status |
|---|---|---|
| 186 CLDR locales ship baked numbers, dates, lists, plurals, display names, collation and message data | `glotte.gen/main.blood` default locale list; `glotte/locales_tests.blood` (6 tests); regenerated `glotte.data/*_data.blood` | tested |
| Expanded locales format correctly: grouping (incl. Indian `12,34,567.89` and NBSP separators), list patterns, long dates, display language names | `glotte/locales_tests.blood` | tested |
| Region variants (`fr-CA`, `de-AT`, `pt-BR`) resolve to their base language in list patterns | `glotte/list_tests.blood` "region variants resolve to their language" | tested |
| Plural fast path agrees with the general bytecode evaluator for all 186 locales, cardinal and ordinal | `glotte/plural_tests.blood` "fast path agrees with bytecode" | tested |
| Plural categories, operands and rules match ICU4X fixtures; double oracle agrees | `glotte/plural_conformance_tests.blood` (4 tests) | tested |
| MF2 official suite replay 462/462 | `glotte/msg_conformance_tests.blood` "mf2 official suite replay" | tested |
| MF2 parser round-trip 326/326 over official suite | `glotte/msg_conformance_tests.blood` "mf2 parser round-trip over official suite" | tested |
| Collation conformance: 0 inversions on NON_IGNORABLE and SHIFTED SHORT (210155 comparisons each) | `glotte/collate_conformance_tests.blood` | tested |
| HTML rendering escapes XSS payloads and whitelists safe markup | `glotte/msg_html_tests.blood` ("html escapes xss payload in argument values", "html markup whitelist maps to safe tags") | tested |
| Catalogue audit flags missing plural categories, placeholder drift, missing keys and empty messages | `glotte/catalog_tests.blood` | tested |
| Locale canonicalize, likely subtags, fallback chains and RFC 4647 negotiation follow CLDR/ICU4X fixtures | `glotte/locale_tests.blood` | tested |
| RTL detection covers ar, he, fa, ur and rejects LTR locales | `glotte/locales_tests.blood` "expanded locales right to left"; `glotte/locale_tests.blood` "text direction classes rtl and ltr locales" | tested |
| Number hot path, currency/bytes, MF2 simple render and collation compare allocate 0 heap bytes | `@budget(max_heap_allocs: 0)` in `glotte/num_tests.blood`, `glotte/msg_tests.blood`, `glotte/collate_tests.blood` | tested |
| Numeric core uses Decimal/digit arithmetic, no `f64` | no `f64` in `glotte/num.blood`, `glotte/plural.blood`, `glotte/date.blood` (source grep) | inspected |
| No regex in library or tooling sources | source grep of `glotte/`, `glotte.gen/`, `glotte.cli/` | inspected |
| Runtime never parses CLDR/JSON/message source: data is baked by `glotte.gen` | `glotte/package.blood` (`caps: []`), generated tables under `glotte.data/` | inspected |
| Library package is pure: `caps: []`, no `needs` in rendering functions | `glotte/package.blood`; `blood check` ok | inspected |
| Workspace test suite 227/227 | `blood test` (2026-12-28, Blood 0.0.26) | tested |
| Published external consumer contract resolves and checks | `./tools-consumer.sh v0.5.0` | tested |
| Head-to-head performance vs parla-blood and blood-i18n is measured, not claimed | `bench-competitors/` + `docs/competition.md` (2026-12-28, samples 5) | measured |
