---
title: "Architecture"
description: "Grounded in real code: Blood v0.0.25 installed (blood --version OK, skill read), 14 i18n libraries studied, and the idioms verified in the Blood repo (std/unicode.blood, pkg/regex/"
type: explanation
sidebar:
  order: 1
---
Grounded in real code: Blood `v0.0.25` installed (`blood --version` OK, skill read),
14 i18n libraries studied, and the idioms verified in the Blood repo (`std/unicode.blood`,
`pkg/regex/ucd/`, `pkg/time/`, `pkg/decimal/`, `std/perf/bench.blood`, `docs/guide/perf.md`,
`compiler/drive/cli_parse.blood`).

The glotte choice is validated: frozen spec (CLDR/TR35), official conformance corpora,
and the "build-time table generator" mechanic **already has two in-tree precedents**
(`std/unicode.blood`: two-stage tables generated from a pinned UCD, zero alloc;
`pkg/regex/ucd/unicode16_props.blood`: ranges packed as base-64 delta-varint `priv const str`).
glotte does not invent a pattern; it extends it from UCD to CLDR.

---

## 0. Verdict in ten lines

1. **Native MF2, not MF1.** Unicode MessageFormat is approved by the CLDR TC and normative
   in TR35. MF1 at runtime would be a compatibility layer — forbidden by the Blood invariant
   "zero back-compat before 1.0". MF1/Fluent/PO enter through a **one-shot converter** in
   `glotte.gen`, never through the runtime.
2. **Data baked, zero runtime parsing.** `glotte.gen` reads pinned CLDR → packed `priv const`
   in `glotte.data`. The runtime only does lookups: sorted trie/index + binary search, const slices.
3. **One code package `glotte`** (namespaces `glotte.locale`, `glotte.num`, `glotte.plural`,
   `glotte.date`, `glotte.list`, `glotte.msg`, `glotte.collate`), `caps: []`, `needs {}` everywhere.
   Pay-per-use plays on the **data**, not on manifests.
4. **MessageFormat compiled to a write plan**: literal pool + packed opcodes, bounds fixed at
   build time, zero-alloc rendering into `std.bytes.Bytes`.
5. **The numeric pivot is `decimal.Decimal`** (96-bit money-grade, already in Blood) + fast paths
   `i64`/`u64`. No `f64` in the core: plural operands come from **digits**, not from binary floats.
6. **Locale is a `Copy` value**, passed explicitly (`Ctx` bsx, params clot). No globals, no hidden mutable state.
7. **Explicit fallback, never silent.** Missing-translation policy chosen when the catalogue is loaded.
8. **Tooling is the value tier**: `check`, `extract`, `fmt`, `debug`, `pseudo` — same rules as
   eslint-plugin-formatjs + Babel checkers + the Lingui pipeline, but on tokens/AST, never regex.
9. **Conformance = official corpora replayed on every commit**: MF2 JSON suite, ICU4X plural
   fixtures, `CollationTest_CLDR_*` (vendored in ICU4X), ICU golden numbers/dates.
10. **Perf measured, not promised**: `@budget(max_heap_allocs: 0)` wrappers, `blood bench --save/--compare`,
    ICU4X/ICU4C rivals via `blood profile --against` (note: `--against` is **profile-only** today;
    `bench` has `--twin`/`--sums` for internal A/B).

---

## 1. Studied corpus: steal / avoid

All cloned under `refs/` (shallow). Verifiable references cited in parentheses.

### ICU4X (Rust) — the architecture reference
`refs/icu4x` — license **Unicode License V3**, the same as `UNICODE-LICENSE.txt` already in Blood:
vendoring/porting data and algorithms is consistent with the repo's existing practice.

**Steal**
- **Marker data pipeline**: one type per data "hunk" (`DecimalSymbolsV1`, `PluralsRulesV1`…),
  request = (marker, locale), response = data + version. Each locale pays only for its hunks
  (`documents/design/data_pipeline.md`, `provider/core/src/lib.rs`).
- **Baked provider**: `provider/data/decimal/data/decimal_compact_long_v1.rs.data` — a `ZeroTrie`
  (locale key → index) + a `VALUES` array of structs, **all `const`**, with annotated cost:
  *1333 B lookup (216 locales) + 20109 B data (145 unique structs)* for compact patterns of
  **all** locales. This is the exact target for `glotte.data`.
- **`fixed_decimal`**: digit-oriented decimal (`digit_at(magnitude)`), made for formatting and
  plural operands — not a disguised float (`utils/fixed_decimal/src/lib.rs`).
- **`Writeable`**: formatting writes into a sink, never returns a `String` by default
  (`components/decimal`, `utils/writeable`). Blood equivalent: `mut out: std.bytes.Bytes`.
- **Sortkey collator**: `Collator::write_sort_key_to(s, sink)`
  (`components/collator/src/comparison.rs:2205`), incremental comparison without a full key for `compare()`.
- **Vertical / horizontal fallback / negotiation separation**
  (`documents/design/locale_fallback_and_negotiation.md`): **never** right-cut naively
  (`sr-Cyrl` ≠ `sr-Latn`), `es-AR → es-419 → es` via likely-subtags.
- **datagen is a separate tool** (`provider/icu4x-datagen`) with locale/domain selection — the model for `glotte.gen`.
- **Vendored conformance fixtures**: `components/plurals/tests/fixtures/{categories,operands,rules}.json`,
  `components/collator/tests/data/CollationTest_CLDR_{SHIFTED,NON_IGNORABLE}_SHORT.txt`.

**Avoid**
- The provider trait tower (10 `provider/*` crates, serde, self-referential `yoke`/`zerofrom`):
  in Blood, `const` slices + a loader suffice; the ownership checker makes the acrobatics pointless.
- The "all locales" volume: as baked source, `datetime` = **19 MB**, `collator` = **3.3 MB**,
  `list` = 265 K, `decimal` = 145 K, `plurals` = 57 K (`du provider/data/*/data`).
  Negotiate the subset **per app at build time**, byte ratchet in CI.
- Their experimental MF2 status: `components/experimental/src/messageformat/mod.rs` only has a parser,
  *"no consumer outside tests until the message builder exists"*. Proof the MF2 field is young:
  we can be best-in-class without debt.

### Unicode MessageFormat 2 — `refs/message-format-wg`
**Steal**
- **The spec as a message layer**: syntax (`.input`/`.local`/`.match`, variants, annotated functions),
  interchange data model + JSON Schema (`spec/data-model/message.json`),
  default function registry: `:string :number :integer :offset :currency :percent :unit :date :time :datetime`
  (`spec/functions/README.md`).
- **Official JSON test suite** (`test/tests/`): `syntax-errors`, `data-model-errors`,
  `pattern-selection`, `fallback`, `bidi`, `functions/{number,integer,offset,currency,percent,date,time,datetime,string}.json`.
  Format `src` / `params` / `exp` / `expErrors` → golden corpus directly replayable in Blood with `std.json`.
- **Error taxonomy** (bad-operand, bad-option, bad-selector, unknown-function…) + **fallback values**:
  an error yields degraded output *and* a diagnostic, never a silent crash.
- **Selection vs formatting separated**: a function can select without formatting (`:test:select`
  in the tests) — this is what makes the write plan compilable.
- **`u:` namespace** for custom functions without breaking conformance.

**Avoid**
- Implementing **Draft** functions as stable: the README says explicitly that some default
  functions and `u:` items are still Draft. Pin the spec version, implement only stable + REQUIRED
  options; the spec allows *"accept but emit Unsupported Operation"* — a conformant escape hatch for the rest.

### messageformat (JS) — `refs/messageformat`
**Steal**
- **Compile-to-plan**: MF1 core transpiles to JS functions; MF2 separates CST → data model → formatters
  (`mf2/messageformat/src/{cst,data-model,resolve}`).
- **Migration converters**: `@messageformat/icu-messageformat-1` (MF1→MF2),
  `@messageformat/fluent` (Fluent→MF2), `@messageformat/xliff` (XLIFF 2, alpha).
  Proof that a one-shot converter suffices — no multi-format runtime.
- **"Message resource" catalogue format** (W3C i18n WG, `mf2/resource`): human-readable text file,
  mandatory locale frontmatter, messages + metadata + comments, lossless CST for tooling.
  Snapshot spec 2026-10-07. **Candidate #1 for glotte's catalogue source format.**

**Avoid**
- Codegen via `eval`/`new Function`: in Blood we compile to **packed data**, not source.
- The JS runtime and its dependencies.

### Project Fluent — `refs/fluent-rs`
**Steal**
- **Syntax / resolution separation** (`fluent-syntax` pure AST, `fluent-bundle` resolver) — same split for MF2.
- **Pseudo-localization** (`fluent-pseudo`): accented/flipped maps + elongation + markers,
  excludes single-character messages and HTML. Port into `glotte pseudo` for QA (truncations, hardcoded strings).
- **Memoization** (`intl-memoizer`): plan cache by key — but here the plan is already baked,
  the cache reduces to an index.
- FTL's linguistic expressiveness (terms, variants, attributes) as a **benchmark for what MF2 must cover**.

**Avoid**
- Runtime parsing + resolution with cycle detection, stringly-typed errors.
- The project's fate: Fluent is deprecated, MF2 supersedes it (messageformat ships Fluent→MF2).
  Do not adopt FTL as the native format.

### formatjs — `refs/formatjs`
**Steal**
- **AST extraction** (babel-plugin): never regex, stable IDs derived from source+description.
- **The eslint-plugin-formatjs rules = the `glotte check` backlog**
  (`packages/eslint-plugin-formatjs/rules/`): `enforce-description`, `enforce-id`,
  `enforce-placeholders`, `enforce-plural-rules`, `no-camel-case` (IDs), `no-complex-selectors`,
  `no-count-without-plural`, `no-emoji`, `no-literal-number-symbol`, `no-literal-string-in-jsx`,
  `blocklist-elements`, `no-invalid-icu`.
- **Build-time pre-parse** + `printer.ts` (CST→canonical source) for `glotte fmt`.

**Avoid**
- 30+ per-calendar `Intl` polyfill packages (`intl-datetimeformat-calendar-*`), data duplication,
  dependence on host `Intl`, `fast-memoize`. Blood compiles native: no polyfill, no host `Intl`.

### Lingui — `refs/js-lingui`
**Steal**
- **`extract` → `compile` pipeline**: extract merges while keeping existing translations and
  marks removed messages **obsolete**; compile validates ICU syntax and emits compact modules.
- **Compiled messages as token arrays** (`packages/message-utils/src/compileMessage.ts`):
  `CompiledMessage = (string | [name, type?, format?])[]` — a serialized plan, not code.
  Blood version: packed opcodes + string pool, even more compact.
- **`extract-experimental` follows imports** from entry points → one catalogue per page.
  Keep for web (bsx): extraction by import graph, not blind glob.
- **PO** catalogues by default (gettext ecosystem), pseudo-localization, dev warnings.

**Avoid**
- Babel macro magic (Blood has no macros; explicit `t()` + token scan).
- The runtime that reinterprets ICU choices on every call.

### Go x/text — `refs/text`
**Steal**
- **`language.Matcher`**: written-intelligibility matching, **Confidence** score, `PreferSameScript`,
  `ParseAcceptLanguage`, `Comprehends(speaker, alternative)` (`language/match.go`).
  The model for `glotte.locale.match`.
- **Generated packed plural tables**: `feature/plural/tables.go` — `pluralCheck{cat: bitfield, setID}`
  per language, generated from CLDR. Small evaluator, no text-rule interpreter.
- **Collate**: per-locale tables + sortkeys (`collate/`), `currency`: fraction digits/rounding per currency.

**Avoid**
- **CLDR pinned to version 32** in `feature/plural/tables.go` — the exact example of data-freshness debt.
  Ours: pinned CLDR version **displayed** (`glotte debug`), update ratchet.
- The never-finished `message` package (Printer/catalog without real MessageFormat), half-mature
  interfaces (`TODO(v1.0.0): consider making Matcher a concrete type`), opaque giant `tables.go`.

### Babel (Python) — `refs/babel`
**Steal**
- **The full gettext workflow**: `extract` / `init` / `update` / `compile`
  (`babel/messages/frontend.py`), fuzzy merge, obsolete management, `checkers.py`
  (catalogue validation) — the DX translators know.
- CLDR access **per feature** (`numbers.py`, `dates.py`, `lists.py`, `plural.py`, `units.py`)
  as the functional breakdown.

**Avoid**
- `locale-data` pickles loaded **at runtime**, slowness, opacity. Our tables are const, readable, versioned.
- The gettext + CLDR double personality in one API.

### twitter-cldr-rb — `refs/twitter-cldr-rb`
**Steal**
- **Importers → generated build-time code** (`lib/twitter_cldr/resources/*_importer.rb`,
  `casefolder.rb.erb`, collation tries): proof that "compiling resources" scales.

**Avoid**
- An artisanal importer **per feature** (30+ files): one generic `glotte.gen` pipeline with markers.
- Monolithic runtime loading and the Ruby cost.

### ruby-i18n — `refs/i18n`
**Steal**: backend simplicity + explicit fallback chain; minimal interpolation.
**Avoid**: **global `I18n.locale`** (thread-local = disguised global state), silent missing
translations, ambiguous symbol/string keys. Blood: locale value, explicit fallback policy.

### i18next — `refs/i18next`
**Steal**: namespaces, nested keys, catalogue/rendering separation.
**Avoid**: configuration soup (`src/defaults.js`: 92 lines, `keySeparator: '.'`,
`nsSeparator: ':'`, `pluralSeparator: '_'`, `contextSeparator: '_'`), suffix-based plurals
`_one`/`_other` instead of real selectors, runtime-parsed interpolation, silent fallbacks.
MF2 replaces all of that with one syntax checked at build time.

### Globalize — `refs/globalize`
**Steal**: "only load what you need" modularity, compilation/runtime split (`globalize-compiler`).
**Avoid**: runtime CLDR JSON parsing, dead project, jQuery-era API.

### jiff — `refs/jiff`
**Steal**: **type separation** (`Timestamp` instant vs `Zoned` vs civil), DST-aware arithmetic,
lossless printing, "pit of success". For glotte: **do not build a datetime engine** —
`std.time.Date`/`Timestamp` + `pkg/time.TimeZone` (pure TZif, already there) do the calculation;
`glotte.date` only **formats**. No implicit "machine locale" timezone in a pure API.

### temporal_rs — `refs/temporal`
**Steal**: the **calendar** abstraction (non-Gregorian calendars are a real i18n need:
buddhist, japanese, hebrew, islamic…), ISO 8601 interchange, PlainDate/PlainDateTime/Zoned separation.
**Avoid**: full Temporal complexity in v1. ISO calendar first; `-u-ca-` rejected with a clear error
until supported; calendar data = a separate marker later.

---

## 2. The six bets, settled

| Bet | Decision | Evidence / reason |
|---|---|---|
| MF1 vs MF2 | **MF2 at runtime, MF1/Fluent/PO in one-shot converters** | MF2 approved by CLDR TC, normative in TR35; Blood forbids compat layers before 1.0; messageformat already ships MF1→MF2 and Fluent→MF2 |
| Catalogue source format | **W3C message resource** (locale frontmatter, lossless CST) + JSON data model for interchange | `mf2/resource` (snapshot 2026-10-07), `spec/data-model/message.json`; PO/XLIFF via converters |
| Package granularity | **1 code package `glotte` + generated `glotte.data` + `glotte.gen` + `glotte.cli`** | precedents `std.perf`, `pkg/time`; pay-per-use lives in data; fewer manifests/grants; split `glotte.collate` only if wasm size demands it |
| Table encoding | **Follow the in-tree idiom**: `priv const str` base-64 delta-varint (ranges) + packed pools + sorted indexes | `pkg/regex/ucd/unicode16_props.blood`, `std/unicode.blood` (two-stage); don't invent a format when the repo has a canonical one |
| Numeric pivot | **`decimal.Decimal` + `i64`/`u64`, no `f64` in the core** | `pkg/decimal` is 96-bit money-grade with zero-alloc codecs; CLDR plural operands (n,i,v,w,f,t,e) read from digits |
| Extraction | **Tokens via the existing Blood lexer (`pkg/syntax`), never regex, never a homegrown Blood parser** | Blood invariant "extend the owner, never mirror locally"; if the full AST is missing, raise the gap upstream rather than copying the parser |

---

## 3. Architecture

### 3.1 Packages & manifests

Workspace `glotte/`:

```blood
// glotte/package.blood — pure code
Package {
    name: "glotte"
    caps: []
    deps: [
        Dep { name: "glotte.data", caps: [] }
        Dep { name: "decimal", caps: [] }
        Dep { name: "time", caps: [] }
    ]
}
```

```blood
// glotte.data/package.blood — GENERATED, regenerated per app (chosen locales + domains)
Package { name: "glotte.data", caps: [] }
```

```blood
// glotte.gen/package.blood — the generator program
Package {
    name: "glotte.gen"
    entry: "glotte.gen.main"
    caps: [.Fs, .Stdio]        // .Net only if fetching CLDR online; by default CLDR is vendored
    deps: [Dep { name: "glotte", caps: [] }]
}
```

```blood
// glotte.cli/package.blood — check / extract / fmt / debug / pseudo
Package {
    name: "glotte.cli"
    entry: "glotte.cli.main"
    caps: [.Fs, .Stdio]
    deps: [
        Dep { name: "glotte", caps: [] }
        Dep { name: "syntax", caps: [] }   // Blood lexer for extract, zero alloc
    ]
}
```

- All rendering is `needs {}`: testable without host, identical native / VM / wasm (like `pkg/time`).
- `glotte.gen` and `glotte.cli` are the only ones touching `std.sys.Fs`, via `provide { std.sys.Host }` at the edge.
- Publication: git tag, no registry (`blood pkg add github:owner/glotte@v0.1.0`).
- `blood-lint.json { "lexicon": true }` from M0; naming without stutter (`glotte.num.format`, not `glotte.glotte_format`).

### 3.2 Data pipeline — `glotte.gen`

One program, **markers** (one type per hunk), one pinned CLDR version:

```
Pinned CLDR (vendored, Unicode License V3 — already the Blood repo practice)
  → XML/JSON reading (at build time, not runtime)
  → normalization per marker: DecimalSymbolsV1, PluralsRulesV1, ListPatternsV1,
    DatePatternsV1, DateSkeletonsV1, RelativeTimeV1, CollationRootV1, CollationTailoringV1,
    LocaleAliasesV1, LikelySubtagsV1, NumberingSystemsV1, CurrencyDataV1, MessagePlansV1…
  → packed encoding: base-64 delta-varint ranges (ucd idiom), u16/u32 pools, sorted indexes
  → writes glotte.data/*.blood (priv const + pub accessors) + size report per locale/domain
```

- **Build-time selection**: `glotte.gen --locales fr,en,ar,ja --domains num,plural,date,list,msg,collate`.
  The app pays only for what it asks; the byte report is a versioned artifact (CI ratchet).
- **Baked fallback**: vertical fallback chains (likely-subtags) are resolved **at build time**;
  the runtime does not recompute `es-AR → es-419 → es`, it reads the pre-resolved chain for the requested locale.
- **One CLDR parser** in gen; the runtime never parses data.
- Order of magnitude verified in ICU4X (all locales, baked source): plurals 57 K, decimal 145 K,
  list 265 K, collator 3.3 M, datetime 19 M. A subset fr+en+ar+ja is far below; compact
  patterns across all locales weigh only ~21 K data + 1.3 K lookup.
  Initial target: **num+plural+list < 40 KB per locale**, date calibrated in M1, collate root in M3.

### 3.3 `glotte.locale`

```blood
pub struct Locale { /* Copy: packed lang, script, region, -u- extensions (nu, ca, co, kn, hc) */ }

pub fn parse(s: str) -> Locale fails { Error }
pub fn canonicalize(l: Locale) -> Locale            // baked alias table (BCP47 registry + CLDR)
pub fn chain(l: Locale) -> [Locale]                 // pre-resolved vertical fallback, script-aware
pub fn match_accept(header: str, supported: [Locale]) -> Locale   // Accept-Language, q-values
pub fn best_match(want: [Locale], supported: [Locale]) -> Match   // + Confidence
```

- Steal x/text: written intelligibility (`Comprehends`), `PreferSameScript`, confidence.
- Steal ICU4X: likely-subtags to infer script (`sr` → `sr-Cyrl`), **never** naive right-cut.
- Typed `-u-` extensions: `nu` (numbering system → digit LUT), `co` (collation),
  `ca` (calendar, cleanly rejected while ISO-only), `kn` (numeric ordering), `hc` (hour cycle).
- No global locale: the bsx `Ctx` / clot params carry the value.

### 3.4 `glotte.num` + `glotte.plural`

```blood
pub struct NumberOptions {
    style: Style = .Decimal          // .Percent .Scientific .Compact .Currency .Unit
    min_fraction: u8 = 0
    max_fraction: u8 = 3
    rounding: decimal.Rounding = .HalfEven
    grouping: Grouping = .Auto       // CLDR sizes (en 3,3; hi 3,2), minimumGroupingDigits
    numbering: Numbering = .Auto     // -u-nu-: digit LUT per system (arab, deva…)
}

// Integer fast paths + decimal pivot, direct writes into Bytes
pub fn format_i64(n: i64, loc: Locale, o: NumberOptions, mut out: std.bytes.Bytes)
pub fn format_u64(n: u64, loc: Locale, o: NumberOptions, mut out: std.bytes.Bytes)
pub fn format(d: decimal.Decimal, loc: Locale, o: NumberOptions, mut out: std.bytes.Bytes)

pub fn category(loc: Locale, d: decimal.Decimal, kind: PluralKind) -> Category
// Category: .Zero .One .Two .Few .Many .Other — cardinal AND ordinal
```

- **Zero alloc**: digits via per-system LUT, CLDR grouping sizes, `push_bytes`/`push_str` by
  segments (not byte by byte), `write_spare` if needed.
- **Plurals = packed data + small evaluator** (steal x/text `pluralCheck{cat,setID}` and ICU4X):
  operands `n,i,v,w,f,t,e` read from the **decimal digits** (steal `fixed_decimal`),
  never from an `f64` (0.1+0.2 must not change the category).
- CLDR rules (finite grammar: `and/or/mod/in/within/=/!=`) compiled to packed bytecode by
  `glotte.gen`; the evaluator is total, allocation-free, tested by double oracle (§6).
- Currencies: fraction digits + rounding per currency (steal x/text `currency`), CLDR symbols,
  display names in M4. Compact: CLDR patterns (~21 K all locales in ICU4X shows it's small).

### 3.5 `glotte.date` + `glotte.list`

- **No datetime engine**: `std.time.Date`/`Timestamp` + `pkg/time.TimeZone` (pure TZif v1–v4,
  `Unique/Ambiguous/Gap` resolution already there). `glotte.date` formats, does not calculate.
- CLDR styles (full/long/medium/short) + **skeletons** (`yMMMd`, `Hm`…): resolution
  `availableFormats` + `appendItems` **at build time** when the skeleton is known, at runtime
  otherwise (small lookup on baked tables). This is the "compiler" part of date formatting.
- Fields: eras, stand-alone vs format months (baked horizontal fallback), days, dayPeriods,
  time zones (CLDR names), 12/24 cycles (`-u-hc-`).
- **Relative**: "3 days ago" / "in 3 days" via CLDR `dateFields`, plural integrated.
- **Intervals**: M2+ (CLDR interval patterns, greatest differing field).
- `glotte.list`: `and/or/unit` patterns × `start/middle/end/2` — trivial, zero alloc, M1.
- Calendar: **ISO first**; unsupported `-u-ca-` → explicit error (steal temporal_rs: the calendar
  abstraction comes as a separate marker, not as debt in the formatter).

### 3.6 `glotte.msg` — MF2 compiled to a write plan

The core bet. Three stages, **one canonical parser** (Blood invariant "one canonical thing"):

```
source catalogue (message resource, lossless CST)
  → MF2 parser (CST) → data model (spec/data-model) → validation (glotte check)
  → lowering into a PLAN: literal pool + packed opcodes (u32 offsets)
      PushLit(off,len) | PushArg(slot, fn, opts_off) | Select(fn, variants_off) | …
  → baked into glotte.data (MessagePlansV1), bounds verified at build time
```

Runtime:

```blood
pub fn render(plan: PlanView, args: [Arg], loc: Locale, mut out: std.bytes.Bytes) -> Option<MsgError>
pub fn render_diag(plan: PlanView, args: [Arg], loc: Locale, mut out: std.bytes.Bytes, mut errs: Vec<MsgError>)
```

- **Zero parsing per call**: the plan is baked; lookup by key = sorted index / binary search.
- **Zero alloc**: `.input`/`.local` declarations evaluated into **stack** slots (bound `MAX_DECLS`
  checked by gen, hard build-time rejection if exceeded); selection = resolve selectors then
  variant lookup (sorted keys); pattern = series of `push_bytes(s[a..b])` / number formatting.
- `render` = total hot path, returns the first error + conformant MF2 fallback output;
  `render_diag` = tooling/test path with the full list (`expErrors` of the official suite).
- Plurals/genders: read from CLDR tables via `glotte.plural`, no `_one/_other` suffixes.
- Default functions: `:number :integer :percent :date :time :datetime :string :offset` (stable);
  `:currency :unit` accepted with REQUIRED options, the rest Draft → `Unsupported Operation`
  (conformant: the spec allows "accept but unsupported"). `u:` namespace for custom extension.
- **`glotte check` at build time guarantees no errors for known arg types**; runtime errors
  only come from bad external inputs.
- bsx: `t("key", args)` in views, plural categories verified **at build time** per target locale.
- Migration: `glotte.gen import --from mf1|fluent|po` (one-shot converter, steal messageformat).

### 3.7 `glotte.collate` — UCA/Ducet

```blood
pub struct Collator { /* Copy: views on baked root + locale tailoring tables */ }
pub struct CollateOptions { strength: Strength = .Tertiary, alternate: Alternate = .NonIgnorable, case_first: CaseFirst = .Off }

pub fn compare(c: Collator, a: str, b: str) -> Ordering        // incremental, zero alloc
pub fn sort_key(c: Collator, s: str, mut key: std.bytes.Bytes)  // binary key, reused buffer
pub fn sort(c: Collator, mut xs: Vec<str>)                      // via sort_by + compare
```

- Steal ICU4X: `compare` without a full key (collation element iterators), `sort_key` into a sink
  for clot's radix sort — **byte-by-byte comparison, zero alloc per comparison**.
- Data: DUCET + CLDR root + per-locale tailorings (separate markers; bake only requested locales).
- Options: strength (primary→identical), alternate (shifted/non-ignorable), caseFirst;
  `-u-co-` (phonebook, traditional…) and `-u-kn-` (numeric ordering, M4).
- The biggest piece (ICU4X: ~3.3 MB of data for all locales, algorithm ported from ICU4C).
  Official corpus from the first M3 commit (§6). Unicode License V3: clean porting possible.

### 3.8 Errors & fallbacks — the explicit policy

- Error sets are **closed and flat** (Blood style): `glotte.Error` per domain, no catch-all.
- Missing translation: policy chosen **when the catalogue is loaded**:
  `.Fail` (hard rejection, default in dev) or `.SourceLocale` (fallback to source locale, traced).
  **Never** a silent fallback like i18next/ruby-i18n.
- CLDR data fallback: baked at build time (pre-resolved chain), no opaque runtime negotiation.
- MF2: fallback output + diagnostic, conforming to the spec taxonomy.

---

## 4. Performance — measured, not promised

### Budgets (verified in the repo)
- `@budget(max_heap_allocs: 0)` on **private test wrappers** — budgets stop inlining,
  so never on the hot public function (precedent: `std/bytes_tests.blood:99-140`).
  Wrappers: `budget_format_i64`, `budget_format_decimal`, `budget_render`, `budget_compare`, `budget_sort_key`.
- `@budget(max_buffer_copies: 0)` on zero-copy paths (`Bytes.into_str`, slices).
- Hot: `let b: [u8] = s` once, `push_bytes(d[a..b])` per segment, `.clear()` to reuse,
  `Vec.with_capacity`, no `Vec.remove(0)` (perf guide).

### Benches (exact signature, perf guide)
```blood
pub fn bench_num_format_i64(mut b: std.perf.Bencher) -> u64 {
    let out: std.bytes.Bytes = std.bytes.Bytes.with_capacity(64)
    let acc: u64 = 0u64
    while b.step() {
        out.clear()
        glotte.num.format_i64(-1_234_567i64, LOC_FR, OPTS, mut out)
        acc = acc.wrapping_add(out.len())
    }
    acc
}
```
- `bench_*`: `pub`, `mut b: std.perf.Bencher -> u64`, **no `needs`/`fails`/`requires`/type params**
  (a bench declaring `needs` exits 1 before running anything).
- `std.u64.black_box` on checksums; `BenchConfig.bytes_per_iter` for MB/s.
- Benches: numbers/s (i64, decimal, compact, currency), dates/s (styles, skeletons), relative/s,
  lists/s, **messages rendered/s** (simple, plural, nested select), **sortkeys/s**, compare/s,
  locale parse/s, Accept-Language match/s.

### Rivals & ratchet (correction of the initial sketch)
- **`--against` is profile-only today** (`AGENTS.md`, `cli_parse.blood:99`):
  `blood profile glotte.bench.entry --against "icu4x-bench …" --runs 8` — paired runs,
  stdout checksum verified (`--no-checksum` if variable). Rival = small ICU4X binary (Rust, same
  baked-data philosophy) or ICU4C if available; same CPU, overflow checks on both sides.
- **`blood bench --save baseline` then `--compare baseline`**: exit 2 if instructions/allocs/copies rise.
  `--twin NAME` + `--sums TSV` for internal A/B (two Blood implementations).
- `--hw`: instructions/cycles/branch-misses/cache-misses per iteration (median per batch).
- CI: bench ratchet **+ byte ratchet of generated tables** (versioned `glotte.gen` report).
- Initial targets (calibrated in M0, then ratcheted): 0 alloc on all hot paths;
  num/format and msg/render at ICU4X level at equal data on the same machine;
  collate compare zero alloc, sort_key buffer reused. **No absolute numbers promised before measurement.**

---

## 5. DX & tooling — the value tiers

### Catalogue format
- Source: **message resource** (W3C) — locale frontmatter, one key per message, comments/metadata
  for translators, lossless CST (fmt/lint possible without loss).
- Interchange: MF2 JSON data model (`message.json`); PO/XLIFF via converters (steal messageformat/xliff).
- Compiled: baked plans. The compiled catalogue is a build artifact, not an editable file.

### `glotte check` (steal formatjs eslint + Babel checkers + Lingui compile)
Hard reject on:
- missing keys vs source locale, empty keys, malformed MF2 (same canonical parser as runtime);
- **missing plural categories for the target language** (CLDR category table per locale —
  ICU4X `categories.json` fixture as oracle);
- unused variables / missing placeholders (`enforce-placeholders`), incompatible arg types;
- `no-count-without-plural`, `no-complex-selectors`, no-camel-case IDs, `no-literal-number-symbol`,
  `blocklist-elements` (dangerous elements like `<script>`), `enforce-description` (optional, for translators).

### `glotte extract`
- Scan `.blood`/`.bsx` via the **existing Blood lexer** (`pkg/syntax`, zero alloc, 13 languages):
  string literals in call position `t("…")` / `glotte.msg.*`: **tokens, never regex**.
- No homegrown Blood parser (invariant "extend the owner"); if the full AST is missing to
  distinguish call positions, raise the compiler gap upstream, no local copy.
- Lingui-style merge: keep existing translations, mark removed ones **obsolete**,
  extract metadata (description, context) into comments.
- Later: extraction by import graph (steal `lingui extract-experimental`) for per-page web catalogues.

### `glotte fmt`
- CST → canonical source (steal formatjs `printer.ts`), one key per line, stable order, comments preserved.

### `glotte debug --locale fr-FR --key …`
- Shows: resolved locale + fallback chain, **plural operands (n,i,v,w,f,t,e) + category + rule applied**,
  skeleton → resolved pattern, selected variant, pinned CLDR/Unicode version, locale bytes.
- The tool that makes the "culture" layer debuggable instead of magical.

### `glotte pseudo`
- Pseudo-localization (steal fluent-pseudo/lingui): accentuation + elongation + markers,
  excludes single-character messages and markup; QA truncations / hardcoded strings in bsx.

### Later
- `glotte lsp`: key completion, inline diagnostics (via `blood lsp`), hover = plural rule.
- Dogfood integrations: **aorte** (multi-language help/messages M1), **bsx** (`t()` + build-time
  verified categories M2), **clot** (money/decimal + localized sort M3), **trabecule** (tokenize:
  grapheme boundaries already in `std.text`, sortkeys for the index), all the web.

---

## 6. Conformance — official corpora, goldens, double oracle

| Domain | Official corpus | Where it is |
|---|---|---|
| MF2 messages | JSON suite `src/params/exp/expErrors` (syntax-errors, data-model-errors, pattern-selection, fallback, bidi, functions/*) | `refs/message-format-wg/test/tests/` — vendored in `fixtures/mf2/` |
| Plurals | ICU4X fixtures `categories.json` / `operands.json` / `rules.json` + CLDR samples | `fixtures/plurals/` |
| Collation | `CollationTest_CLDR_{SHIFTED,NON_IGNORABLE}` (short vendored, full from ICU4C) | `fixtures/collation/` |
| Numbers/dates | ICU4C intltest + CLDR testData, ICU4X datetime fixtures | vendored in `fixtures/` (Unicode License) |
| BCP47 | ICU4X `locale_core` canonicalization fixtures | `fixtures/locale/` |

Blood mechanics:
- **Golden runner**: `*_tests.blood` with `test_caps: [.Fs]`, reading vendored corpora
  (precedents `pkg/zip/testdata`, `pkg/image/fixtures`), replayed on every commit — like zsx's 320 cases.
- **Property tests** (`std.gen`, `blood test --fuzz N --seed N --replay TOKEN`):
  round-trip MF2 parse→serialize→parse (data model guarantee), canonicalize(locale) idempotence,
  collate transitivity, format→parse when defined.
- **Double oracle**: packed plural evaluator vs a reference interpreter of the CLDR text rules
  (both must agree on all samples); compiled plan vs a reference MF2 interpreter on the official suite.
  Blood culture: verification by fixed-point, not by trust.
- **`pkg/verify`** (model checking) candidate for the locale matcher / selection evaluator:
  every reachable state of a small model.
- Every plural form, every collation deviate, every date spec covered and replayed;
  a failing corpus blocks the commit (ratchet).

---

## 7. Roadmap

See [roadmap.md](/explanation/roadmap//) and the milestone task lists in `docs/milestones/`.

---

## 8. Risks & mitigations

| Risk | Mitigation |
|---|---|
| **Data volume** (datetime 19 MB / collator 3.3 MB all locales in ICU4X) | Build-time locale+domain negotiation per app; versioned byte report + CI ratchet; baked fallback (no runtime duplication) |
| **MF2 partially Draft** | Pin the spec version; implement only stable + REQUIRED; "accept but Unsupported Operation" for Draft (conformant); official suite = guardrail |
| **Collation is the big piece** (person-years elsewhere) | Official corpus from the first M3 commit; structured port of ICU4X algorithm (Unicode License V3, already Blood practice); short corpus first, full later |
| **Blood pre-alpha, zero back-compat** | Small API surface; pinned `toolchain:`; follow `blood rewrite` / `blood guide upgrading`; don't freeze public API before Blood 1.0 |
| **CLDR freshness** (x/text stuck at CLDR 32) | Pinned version **displayed** (`glotte debug`, gen report), release ratchet issue, fixture non-regression tests |
| **f64 and plurals** | `decimal.Decimal` pivot, digit-based operands; `f64` only through an explicit documented conversion |
| **Translation-framework drift** | Frozen scope: catalogue + rendering + build tooling. No server, no TMS, no runtime network |
| **Extraction reinventing the Blood parser** | Tokens via `pkg/syntax`; AST gap → upstream issue, never a local copy (Blood invariant) |

---

## 9. What glotte will never do

- No global locale or hidden mutable state; no implicit `needs`; `caps: []` on the code.
- No CLDR/JSON/message parsing **at runtime**; no `eval`/source codegen.
- No MF1/Fluent/PO at runtime (one-shot converters only) — zero compat layer.
- No silent fallback on missing translation; explicit, traced policy.
- No `_one/_other` suffix plurals; no per-call parsed interpolation.
- No regex for extraction; no homegrown Blood parser.
- No `f64` in the numeric core; no implicit machine timezone.
- No server, no TMS, no network: **catalogue + rendering, period.**

---

## Appendix A — verified Blood idioms (real files)

- Skill: `blood/skills/blood/SKILL.md` (v0.0.25) — `pub`/`priv`, `mut`/`move`, closed `fails` sets,
  `provide` at the edge, `@derive(Copy)`, `.clear()` reuse, `std.bytes.Bytes` (`push_u64`, `push_str`, `write_spare`).
- Generated tables: `std/unicode.blood` (two-stage UCD, zero alloc, total over UTF-8);
  `pkg/regex/ucd/unicode16_props.blood` (delta-varint base-64 ranges in `priv const str`).
- Bench: `std/perf/bench.blood` (`Bencher`, `BenchConfig`, `BenchReport.to_json`, allocs/iter, hw stats);
  `docs/guide/perf.md` (bench_* without needs, `--save/--compare` exit 2, paired `profile --against`,
  `@budget` on private wrappers, black_box).
- Flags: `compiler/drive/cli_parse.blood:95,99` — bench `--twin/--sums/--hw/--save/--compare`,
  profile `--against/--runs/--alloc/--heap-live`.
- Manifests/caps: `blood guide packages` (caps [], Dep/Grant, git tag publication, toolchain pin).
- Reusable building blocks: `pkg/decimal` (96-bit money-grade, zero-alloc codecs, Rounding),
  `pkg/time` (pure TZif v1–v4, `resolve_local` Unique/Ambiguous/Gap), `std.time` (civil Date, Timestamp),
  `std.text` (UAX#29 graphemes, case folding), `pkg/syntax` (zero-alloc Blood lexer), `pkg/verify` (model checking).
- Data license: `UNICODE-LICENSE.txt` already in Blood; ICU4X under Unicode License V3 (`refs/icu4x/LICENSE`).

## Appendix B — studied repos

`icu4x`, `message-format-wg`, `fluent-rs`, `messageformat`, `formatjs`, `js-lingui`, `i18next`,
`globalize`, `i18n` (ruby), `twitter-cldr-rb`, `text` (Go x/text), `babel`, `jiff`, `temporal` (temporal_rs).
