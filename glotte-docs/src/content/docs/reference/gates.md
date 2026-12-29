---
title: "Gates and status"
description: "milestone: v0.5.0 — 186 CLDR locales toolchain: Blood 0.0.26 (export PATH=\"$HOME/.blood/bin:$PATH\") verified: local macOS arm64 and GitHub Actions (run 52342552162, workflow ci.yml"
type: reference
sidebar:
  order: 2
---
milestone: v0.5.0 — 186 CLDR locales
toolchain: Blood 0.0.26 (`export PATH="$HOME/.blood/bin:$PATH"`)
verified: local macOS arm64 and GitHub Actions (run 52342552162, workflow `ci.yml`, green
2026-12-28: fetch, check, lint, test, conformance).

## Gate (ratchet: these counts are floors, never lowered)

| Gate | Command | Last local result |
|---|---|---|
| Typecheck | `blood check` | ok |
| Lint | `blood lint` | exit 0 (advisory lints only) |
| Tests | `blood test` | **227/227** (CI 227/227) |
| MF2 official suite | `glotte/msg_conformance_tests.blood` | **462/462** |
| MF2 parse round-trip | `glotte/msg_conformance_tests.blood` | **326/326** |
| Plural conformance | `glotte/plural_conformance_tests.blood` | categories + operands + rules + double oracle green |
| Collation conformance | `glotte/collate_conformance_tests.blood` | 0 inversions (non-ignorable + shifted, 210155 comparisons each) |
| External consumer | `./tools-consumer.sh v0.5.0` | ok (`glotte@v0.5.0`) |

Reducing a fixture, skipping a test, or lowering any count above is a regression. New locales or
domains raise the floor; nothing lowers it.

## Shipped state

- **186 CLDR locales** (en, fr, ar, ja, ru, de, es, it, pt, zh, ko, hi, pl, tr, id, nl, sv, da, fi,
  nb, is, uk, cs, sk, hu, ro, bg, el, hr, sr, sl, lt, lv, et, he, fa, ur, vi, th, ms, fil, bn, ta,
  ca, cy, af, sq, kk, hy, sw), CLDR JSON vendored under `data/cldr/` and every data domain baked
  by `glotte.gen`: locale, plural (213 rules + fast predicates), num, date, list, display,
  collate, msg.
- **Runtime** (`glotte`, pure `caps: []`, no `needs`): locale, plural, num, date, list, msg
  (MF2 compile/render, HTML + parts, JSON catalogue/audit/Translator), collate, display.
- **Tooling**: `glotte.cli` (check, extract, fmt, debug, pseudo, lsp) on aorte with thrombin
  diagnostics; `glotte.bench`; `bench-competitors` head-to-head harness.
- **Docs**: `docs/architecture.md`, `docs/roadmap.md`, milestones M0–M4, `docs/competition.md`
  (results + steal list), `CLAIMS.md` (this ratchet's ledger), `CHANGELOG.md`.

## Performance (one run, Apple Silicon arm64, `bench-competitors`, samples 5)

Recorded in `docs/competition.md`. Representative medians: plural ar/sl/lt triple 8.8 ns,
list format 80.8 ns, MF2 markup 771 ns (14.6× blood-i18n), currency de-DE 353 ns vs 1352 ns,
i64 number 160 ns vs 178 ns. Remaining targets: Accept-Language lookup (~12.7 µs vs ~4 µs),
plural pl/ru/fr triple (noisy, ~73 ns vs ~25 ns), number decimal (parity).

## Known gaps

- `bench-competitors` and `refs/parla-blood` are local-only workspace members (excluded from
  `workspace.blood` so fresh clones and CI pass).
- `halyard.yml` is gated off (`if: false`, manual dispatch) until halyard publishes a prebuilt
  installer; the local `halyard plan --format json` run passes (all packages `skipped: no_changes`).
- Accept-Language negotiation is the slowest hot path against the competitors (see performance).
