# `pkg/i18n/tests/` Agent Map

Path-scoped rules for unit, property (`pkg/verify`), `@budget`, `@tag("fuzz")`, and `blood bench` suites in `pkg/i18n/tests/` on Blood `0.0.28`.

## Non-Discoverable Invariants

1. **Role Ownership Split:**
   - `core-standards-engineer` (13 suites): `locale_tests.blood`, `negotiate_tests.blood`, `plural_tests.blood`, `number_tests.blood`, `currency_tests.blood`, `units_datetime_list_tests.blood`, `measure_duration_tests.blood`, `ranges_skeletons_parts_tests.blood`, `display_parse_tests.blood`, `cldr_provider_tests.blood`, `collator_tests.blood`, `text_case_segment_tests.blood`, `core_hardening_tests.blood`.
   - `message-catalog-engineer` (8 suites): `message_catalog_tests.blood`, `mf2_translator_tests.blood`, `compiled_catalog_tests.blood`, `localizer_tests.blood`, `mf2_phase5_tests.blood`, `tms_formats_tests.blood`, `i18n_gen_tests.blood`, `message_hardening_tests.blood`.
   - `docs-qa-release-auditor`: `bench_tests.blood`, `conformance_{mf2,cldr,text}_{data,tests}.blood`, `verify_fuzz_tests.blood`, `verify_fuzz_v2_tests.blood`, `verify_fuzz_phase{2,4,5,6,7,8,11}_tests.blood`, `AGENTS.md`.
2. **Benchmark Lockstep (`bench_tests.blood`):**
   - `std.perf.Bencher` and `fn bench_*` may exist ONLY in `pkg/i18n/tests/bench_tests.blood` (never in library `*.blood` or companion tests).
   - Every non-`priv` benchmark (`fn bench_*` or `std.perf.Bencher` param) MUST be listed as `--entry i18n.<fn>` in BOTH `scripts/gate.sh` and `.githooks/pre-commit` (enforced by `scripts/check-arch.py`).
   - Note: `blood bench --compare REF` exits `1` on 0 matching hits in Blood `0.0.28`.
3. **VM Fuzz Tagging (`@tag("fuzz")`) & Blood `0.0.28` `Tape` Semantics:**
   - Every `test "..." (..., std.Tape)` target across `pkg/*/tests/` MUST carry `@tag("fuzz")` (enforced by `scripts/check-arch.py`).
   - In Blood `0.0.28`, non-prop `Tape` trials skip on `reject()`/`assume(false)` only on clean return; always return early after rejecting.
   - Any future `verify.Spec.refine*` state/action/snapshot types require `std.Storable`.
   - Native guard (`blood test --release --guard --skip-tag fuzz`) and sanitizers (`--asan` / `--ubsan --skip-tag fuzz`) skip fuzzers; run `blood test --fuzz 10s --tag fuzz` to exercise them.
4. **Zero-Alloc Guards:**
   - Never relax `@budget(max_heap_allocs: 0)` guards or delete failing assertions.
