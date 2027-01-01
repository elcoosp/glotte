# Changelog

## v0.9.2 — Blood 0.0.30

- Toolchain bump 0.0.29 → 0.0.30: `blood pkg update`, workspace pin raised, no source rewrites
  required.

## Unreleased

- `glotte.num.Grouping.None` renamed to `glotte.num.Grouping.Off` (clears the 0.0.29
  `enum_none_variant` advice); internal rounding helper now takes a `RoundInput` struct
  (clears `bool_param_flag`).

## v0.9.1 — Blood 0.0.29

- Toolchain bump 0.0.28 → 0.0.29: `blood pkg update`, workspace pin raised,
  `blood rewrite --to 0.0.29 --from 0.0.28 --apply` (renamed `decimal.Decimal.mul_with`
  to `decimal.Decimal.checked_mul` in `glotte/msg_render.blood`).
- New lint rules on 0.0.29: nothing new flagged in `glotte`, `glotte.data`, `glotte.gen` or
  `glotte.cli`; the three existing advice lints remain.

## v0.9.0 — Blood 0.0.28

### Changed
- Toolchain bump 0.0.26 → 0.0.28: `blood pkg update`, workspace `Grant { source: .Blood }`,
  rewrite applied the pin; full gate green (check ok, lint 0, 227/227).

## v0.8.0 — 186 locales

### Added
- 61 more CLDR locales (186 total): hsb, ht, ia, ie, ii, jgo, kaa, kea, kgp, kok, ks, ksh, ku,
  kxv, lij, lld, lmo, lrc, mai, mgo, mni, mt, mzn, nds, nn, no, nqo, nso, om, os, pcm, pis, pms,
  prg, qu, raj, sa, sah, sat, sc, scn, se, shn, st, syr, szl, ti, tk, tn, to, tok, tpi, tyv, vec,
  vmw, wae, wo, xnr, yrl, yue, za. Regenerated: 639 plural rules, 11160 list patterns, 10012
  date skeletons, 163 metazones.
- Chunked metazone name table (16 locales per chunk) to keep generated string tables small,
  fixing a codegen segfault at this locale count.

## v0.7.0 — 125 locales

### Added
- 25 more CLDR locales (125 total): ak, ast, bgc, bgn, bho, blo, bo, brx, bss, bua, ccp, ce,
  cho, chr, csw, cv, doi, dsb, dz, ee, eo, fur, fy, gaa, gsw. Regenerated: 541 plural rules,
  7500 list patterns, 8157 date skeletons, 163 metazones.
- Coverage loop and golden values for the 25 new locales.

## v0.6.0 — 100 locales, Blood 0.0.26

### Added
- 50 more CLDR locales (100 total): be, bs, mk, ka, az, uz, ky, tg, mn, my, km, lo, si, ne, mr,
  gu, pa, te, kn, ml, or, as, zu, xh, ha, yo, ig, am, so, rw, lb, fo, ga, gd, br, eu, gl, oc,
  rm, ckb, ps, sd, tt, ug, jv, su, ceb, mi, yi, ba. Generated data now covers 393 plural rules,
  6000 list patterns, 5580 date skeletons, 163 metazones.
- Coverage tests for the new locales: non-empty numbers/lists/dates/display/plurals over all 50
  new tags, plus golden values (be, eu, ckb native digits, ka, km, gd, plural categories).
- Generator now tolerates locales without ordinal rules (xh) and without metazone names (ckb).

### Changed
- Toolchain 0.0.26: pooled plural bytecode (`program_range` + `program_byte`), declared CLI deps
  (`glotte.data`, `decimal`), `blood pkg fetch` in CI, `glotte.cli` deps updated.

## v0.5.0 — 50 CLDR locales

### CI
- GitHub Actions `ci.yml` (Blood 0.0.25: check, lint, test, conformance suites, non-blocking
  pending remote runner) and read-only `halyard.yml` (`halyard plan --format json`).
- `docs/STATUS.md` gate ratchet and `docs/CLAIMS.md` claims ledger.

### Added
- 50 supported locales (up from 15): en, fr, ar, ja, ru, de, es, it, pt, zh, ko, hi, pl, tr,
  id, nl, sv, da, fi, nb, is, uk, cs, sk, hu, ro, bg, el, hr, sr, sl, lt, lv, et, he, fa, ur,
  vi, th, ms, fil, bn, ta, ca, cy, af, sq, kk, hy, sw. CLDR JSON vendored for every locale and
  all data domains regenerated (locale, plural, num, date, list, display, collate, msg).
- 213 plural rules across the 50 locales; fast-path predicates regenerated for all of them.
- Expanded-locale coverage suite (`glotte/locales_tests.blood`): number grouping (incl. Indian
  12,34,567.89), list patterns, long dates, display language names, plural categories, RTL.
- Plural fast-vs-bytecode agreement sweep now runs across all 50 locales.

### Fixed
- Plural language code now uses three bytes, so `fil` no longer collides with `fi`.
- `glotte.list` resolves region variants (`fr-CA`, `de-AT`, `pt-BR`) to their base language.

## v0.4.0 — competitive parity (vs parla-blood, blood-i18n)

### Added
- 15 supported locales (en, fr, ar, ja, ru, de, es, it, pt, zh, ko, hi, pl, tr, id) with CLDR
  data vendored and all domains regenerated; plural fast paths for 17 locales (+ sl, lt).
- `glotte.msg.render_html` / `render_source_html` (XSS-safe escaping, whitelisted markup) and
  `render_parts` (Text/Arg/Markup spans) with `Part`/`PartKind`.
- `glotte.catalog`: `Catalog.from_json` / `merge_json` / `merge_json_locale`, `Translator`
  (fallback chain, render/render_diag), `audit` / `audit_against` (missing plural categories,
  placeholder drift, missing keys, empty messages).
- `glotte.num.format_currency_minor` (ISO 4217 fraction digits, Standard/Accounting),
  `format_bytes` (SI/IEC), per-locale currency symbols and accounting patterns baked.
- `glotte.locale`: `Direction` / `text_direction` / `is_rtl`, RFC 4647 `negotiate_lookup` and
  `negotiate_filter`, `parse_posix` / `from_env`, q=0 exclusions.
- Plural fast paths generated from CLDR rules (`fast_category`), fallback to the general bytecode
  evaluator; fast-vs-bytecode agreement sweep test.
- `bench-competitors/` head-to-head harness (glotte vs parla-blood vs blood-i18n) and
  `docs/internal/competition.md` analysis, results and steal list.

### Performance
- Plural integer evaluation: generated fast predicates (20x faster than bytecode path).
- Head-to-head (same machine, samples 5): wins on plural, currency, date, locale parse, MF2
  markup; parity/optimisation targets tracked in `docs/internal/competition.md`.

## v0.3.1 — diagnostics alignment

- All CLI diagnostics (check, extract, fmt, pseudo, debug) route through the shared
  thrombin-backed `glotte.cli.emit` helper (kind by GLT prefix, severity per THRO-1 mapping).
- Stable codes: GLT-0101..0105 (check), GLT-0201 (extract), GLT-0301/0302 (fmt), GLT-0401
  (pseudo, warning), GLT-0501..0504 (debug, warning), GLT-0150 (render diagnostic).

## v0.3.0 — performance, DX, remaining M4

### Added
- Time zone names in `glotte.date`: `format_zone`, `format_datetime`, `format_pattern` with baked
  CLDR zone/metazone names and GMT/UTC offset fallbacks (`-u-hc-` aware).
- Numeric `Style.Compact` (CLDR compact patterns short/long) and `Style.Unit` (234 CLDR unit ids,
  short/long, plural-aware patterns) with `with_unit` / `format_unit`.
- Collation tailorings for `sv` and `es` built generically from CLDR rules; `en`/`fr`/`de` map to
  root per CLDR standard collation.
- `glotte lsp`: JSON-RPC 2.0 LSP server (initialize, didOpen/didChange, hover on message keys with
  plural info, key completion from `i18n/*.mf2`, shutdown/exit).
- `glotte extract --graph`: follows `import`/`use`/`export ... from` paths to collect sources.
- `examples/wasm` pure wasm module: 105,473 bytes (`docs/wasm-size.md`).
- Benchmarks: 17 total (added collation, zone, datetime, locale canonicalize/chain).

### Performance
- MF2 render fast path: zero heap allocations for text/plural/number dialogue render
  (`@budget(max_heap_allocs: 0)` test), simple render 2.7x, plural 5.1x, select 6.3x faster.
- Locale match_accept ~100x faster (byte-scan header parsing, q-values as integer permille).
- Collation compare ~2.9x / sort_key ~4x fewer instructions (O(1) BMP maps, ASCII fast path,
  CE buffering).
- Plural integer fast path; number formatting avoids repeated locale/digit lookups.

### Fixed
- External consumers of `glotte` are cap-free: benchmarks moved to their own `glotte.bench`
  workspace package (v0.2.1); `tools-consumer.sh` guards against regressions.
- aorte pinned to v0.1.1; CLI `check` diagnostics rendered through thrombin Snapshot.

### Known limitations
- Time zones need the caller's resolved zone id + offset (no DST engine).
- MF2 fast path covers ASCII text, string/number/integer/percent, <=4 decls/selectors; the general
  renderer handles the full feature set.
- Compact `count-1` literal exceptions, unit `perUnitPattern`, and non-standard CLDR tailorings
  (de phonebook, es traditional) are not baked.
- LSP columns are byte-based; completion scans direct `i18n/*.mf2` files.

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
