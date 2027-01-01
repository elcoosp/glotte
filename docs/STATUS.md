# STATUS — glotte

milestone: v0.5.0 — 186 CLDR locales
toolchain: Blood 0.0.29 (`export PATH="$HOME/.blood/bin:$PATH"`)
verified: local macOS arm64 and GitHub Actions (run 52342552162, workflow `ci.yml`, green
2026-12-28: fetch, check, lint, test, conformance).

## Gate (ratchet: these counts are floors, never lowered)

| Gate | Command | Last local result |
|---|---|---|
| Typecheck | `blood check` | ok |
| Lint | `blood lint` | exit 0 (advisory lints only) |
| Tests | `blood test` | **229/229** (CI 227/227) |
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
- **Docs**: `docs/architecture.md`, `docs/roadmap.md`, milestones M0–M4, `docs/internal/competition.md`
  (results + steal list), `CLAIMS.md` (this ratchet's ledger), `CHANGELOG.md`.

## Performance (one run, Apple Silicon arm64, `bench-competitors`, samples 5)

Recorded in `docs/internal/competition.md`. Representative medians (5 interleaved runs, load 16-20, vs blood-i18n v1.3.1): plural single
16.9 vs 26.1 ns, plural triples 13.9/16.9 vs 15.4/17.7 ns, list 15.6 vs 28.9 ns, currency
35.1 vs 48.9 ns, date 22.9 vs 52.4 ns, locale parse 64.2 vs 96.2 ns, MF2 markup 117.8 vs
1440 ns, MF2 plural 81.5 vs 438.7 ns. Loses: Accept-Language 1522 vs 379.7 ns,
i64 179.3 vs 150.7 ns; decimal parity 255.9 vs 250.4 ns. Full table: docs/internal/competition.md.

## Known gaps

- `bench-competitors` is a local-only workspace member (excluded from `workspace.blood` so
  fresh clones and CI pass); its vendored blood-i18n is patched for the 0.0.29 decimal renames
  and the parla benches are removed until parla-blood supports 0.0.29.
- `halyard.yml` is gated off (`if: false`, manual dispatch) until halyard publishes a prebuilt
  installer; the local `halyard plan --format json` run passes (all packages `skipped: no_changes`).
- Accept-Language negotiation is the slowest hot path against the competitors (see performance).
