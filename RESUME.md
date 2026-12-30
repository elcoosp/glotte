# RESUME — glotte

Updated: 2026-12-28 (before Mac shutdown)

## State

- **Head commit:** see `git log --oneline -1`; latest is the README/badges standard pass (docs/STATUS.md, docs/CLAIMS.md moved under docs/)
- **Latest tag:** `v0.5.0` at `877852b` (pushed, external consumer gate `./tools-consumer.sh v0.5.0` ok)
- **Working tree:** clean, everything pushed to `https://github.com/elcoosp/glotte`
- **Toolchain:** Blood 0.0.28 — `export PATH="$HOME/.blood/bin:$PATH"`

## Done this session

1. **v0.5.0 — 186 CLDR locales.** Vendored CLDR JSON for 35 new locales under `data/cldr/`
   (50 total), regenerated every domain (locale, plural 213 rules, num, date, list, display,
   collate, msg). Fixed the `fil`/`fi` plural code collision (3-byte code) and base-language
   fallback for region variants in `glotte.list`. Added `glotte/locales_tests.blood` (grouping,
   lists, dates, display, plurals, RTL) and expanded the plural fast-vs-bytecode agreement sweep
   to all 186 locales. Docs updated (README, AGENTS.md, CHANGELOG, docs/internal/competition.md).
2. **halyard dogfood.** `.github/workflows/halyard.yml` (read-only, non-blocking): builds halyard
   from `feat/blood-ecosystem`, runs `halyard plan --format json`. Verified locally: exit 0, valid
   `halyard-plan/v1` JSON, 8 packages `skipped: no_changes` at v0.5.0.
3. **CI + ratchet ledgers.** `.github/workflows/ci.yml` (Blood 0.0.28: check, lint, test,
   conformance suites), `STATUS.md` (gate ratchet + known gaps), `CLAIMS.md` (claims → evidence).

## Local gate (last run, all green)

- `blood check` ok · `blood lint` exit 0 · `blood test` **227/227**
- MF2 462/462, parse round-trip 326/326, plural conformance + double oracle, collation 0 inversions
- `./tools-consumer.sh v0.5.0` ok

## Post-restart work (2026-12-28 evening)

- README rewritten to the create-readme standard with the harmonised badge row; ledgers moved to
  `docs/STATUS.md` and `docs/CLAIMS.md`; GitHub description + topics set.
- `halyard.yml` gated off (`if: false`, manual dispatch only) per Louis: no more compiling halyard
  from source in CI. Re-enable with the prebuilt installer snippet when Bloody broadcasts it.

## Blocker / next step

GitHub Actions is enabled on the public repo (`actions/permissions` → enabled), but **no hosted
runner picks up jobs**: runs 52298742170 (halyard), 52306192627 (halyard), 52306192683 (ci) and the
renovate runs have been `queued` for 45+ min with no `runner_name` and no steps.

Next, once the machine is back:
1. `gh run list -R elcoosp/glotte -L 5` — check whether the queue cleared. If still stuck, inspect
   repo/account Actions settings/billing or re-queue with `gh run rerun <id>`.
2. When the `ci` run completes: confirm check + lint + test + conformance are green, then note the
   runs in `STATUS.md` (replace "CI pending" with the run URL), commit and push.
3. When the `halyard` run completes: read its log; if `cargo install` fails in CI (first build is
   ~6 min), add `Swatinem/rust-cache@v2` and/or drop the lockfile knob; `halyard.yml` stays
   `continue-on-error: true` until green.
4. Optional perf follow-ups from `docs/internal/competition.md`: Accept-Language negotiation (~12.7 µs vs
   ~4 µs competitors), plural pl/ru/fr triple, number decimal parity.

## Commands

```sh
export PATH="$HOME/.blood/bin:$PATH"
blood check && blood lint && blood test
./tools-consumer.sh v0.5.0
```

## CI green (2026-12-28 late)

`ci.yml` run 52342552162 is green: actions/checkout, Blood 0.0.28 install + pin, `blood pkg fetch`,
check, lint, 227/227 tests, conformance. The earlier failure cause was two-fold: `workspace.blood`
listed local-only members (`bench-competitors`, `refs/parla-blood/parla`) and `package.lock`
needed `blood pkg fetch` before `blood check`. Both fixed.
