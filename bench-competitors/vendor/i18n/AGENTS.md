# `pkg/i18n` Agent Map

Core pure-Blood internationalization library (`Package { name: "i18n", version: "1.3.1", caps: [] }`, flat `namespace i18n` plus `gen/` under `namespace i18n.gen`).

## Non-Discoverable Invariants

1. **Strict Purity & Zero FFI (`caps: []`):**
   - `pkg/i18n/package.blood` MUST declare `caps: []` (deps `decimal`, `html`, test dep `verify`), zero `toolchain:`, zero `grants:`, zero `allow_ffi`, and zero `allow_callbacks`.
   - Zero `std.Unsafe`, `ffi:`, `extern service`, `std.ffi.*`, `std.os.*`, `@export`, `@c_fn`, `std.perf.Bencher`, or host `std.sys.*` services (only pure data `std.sys.EnvMap` in `i18n.blood`).
   - Never place child `package.blood` files in internal subfolders (`data/`, `locale/`, `number/`, `datetime/`, `text/`, `collation/`, `mf2/`, `catalog/`, `gen/`).
2. **Downward Core Layering & DoS Bounds:**
   - Core modules (`i18n.blood`, `data/`, `locale/`, `plural*.blood`, `number/`, `units.blood`, `measure*.blood`, `datetime/`, `text/`, `collation/`, `display_names.blood`, `list.blood`) MUST NOT reference `message*`, `mf2/`, `catalog/`, `i18n.gen`, `html`, or `std.json`.
   - Keep all 20 `MAX_*` DoS constants in `i18n.blood`, overflow-safe checks (`a > limit || b > limit - a`), `std.i64.unsigned_abs`, and `html.Url.parse` in `message_parts.blood`.
   - Keep pure `service Localizer`, `service DataProvider`, and `service Mf2Functions` free of host services.
3. **WASM Budget & Lexicon:**
   - Keep `blood-lint.json` `{"lexicon": true}` at `0` findings, `100%` `///` docs (`scripts/arch_docs.py` / `blood map --docs`), `<= 500` lines soft per `.blood` file, and 0-import `wasm32-unknown-unknown` `<= 360,000` B (`./scripts/verify-wasm.sh`).
