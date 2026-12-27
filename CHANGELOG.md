# Changelog

## v0.2.0 — M0-M3 on Blood 0.0.25

### Added
- `glotte.locale`: BCP47 strict parser, CLDR canonicalization (aliases, likely subtags,
  extension ordering), script-aware fallback chains, Accept-Language matching with q-values,
  best-match confidence.
- `glotte.plural`: cardinal and ordinal CLDR rules compiled to packed bytecode; digit-derived
  operands (n, i, v, w, f, t, e); double-oracle conformance against ICU4X fixtures.
- `glotte.num`: decimal/percent/scientific/currency formatting with grouping, numbering-system
  digit LUTs, rounding modes, zero-allocation hot path (`@budget(max_heap_allocs: 0)` verified).
- `glotte.date`: full/long/medium/short styles, skeleton formatting, relative time, day periods.
- `glotte.list`: CLDR `and`/`or`/`unit` list patterns across lengths.
- `glotte.msg`: MessageFormat 2 parser (lossless CST), data model, validator, renderer and
  diagnostics; W3C message-resource catalogue compiler; official MF2 suite 462/462 green;
  MF1/PO/Fluent one-shot importers; zero-alloc text render budget.
- `glotte.collate`: UCA/Ducet collation with NFD, contractions/expansions, implicit weights,
  shifted/non-ignorable variable weighting, strength/caseFirst options, zero-alloc compare and
  binary sort keys; `CollationTest_CLDR_*_SHORT` replayed with 0 inversions.
- `glotte.gen`: end-to-end CLDR → `glotte.data` generator (locale, plural, num, date, list, msg,
  collate) with locale/domain selection and deterministic output.
- `glotte.cli`: aorte-based `check`, `extract`, `fmt`, `debug`, `pseudo` commands.

### Known limitations
- `glotte.date` does not handle time zones: `pkg/time` requires `.Fs`, incompatible with the
  pure `caps: []` core; civil dates are formatted directly.
- Message plans are AST-backed; a packed opcode encoding is a future optimisation.
- Compact/unit number styles currently format as plain decimals.
- Collation tailorings cover the CLDR root, `sv` and `es`; other locales fall back to root.
- Surrogate-containing conformance lines are skipped (Blood `str` is valid UTF-8).

## v0.1.0 — workspace skeleton
- Workspace manifests, vendored CLDR JSON and conformance fixtures, English architecture and
  milestone task lists, aorte-based CLI skeleton.
