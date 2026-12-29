---
title: "glotte"
description: "Public API of glotte."
type: reference
sidebar:
  order: 100
---
Public API of the `glotte` package.

Source: [`glotte/`](https://github.com/elcoosp/glotte/tree/main/glotte)

## Types

### `ArgValue`

```blood
pub enum ArgValue { … }
```

A typed runtime argument.

*Source: `glotte/msg_render.blood:7`*

### `AuditKind`

```blood
pub enum AuditKind { … }
```

Classification of a catalogue audit finding.

*Source: `glotte/catalog.blood:469`*

### `Body`

```blood
pub enum Body { … }
```

Message body: a pattern or a matcher.

*Source: `glotte/msg_model.blood:141`*

### `CatalogError`

```blood
pub enum CatalogError { … }
```

Failure raised while loading a JSON catalogue.

*Source: `glotte/catalog.blood:26`*

### `Category`

```blood
pub enum Category { … }
```

CLDR plural categories, in canonical rule evaluation order.

*Source: `glotte/plural.blood:5`*

### `DeclKind`

```blood
pub enum DeclKind { … }
```

Declaration kind.

*Source: `glotte/msg_model.blood:113`*

### `ErrorType`

```blood
pub enum ErrorType { … }
```

Closed error taxonomy of MessageFormat 2.

*Source: `glotte/msg_model.blood:5`*

### `Item`

```blood
pub enum Item { … }
```

One piece of a pattern.

*Source: `glotte/msg_model.blood:105`*

### `Key`

```blood
pub enum Key { … }
```

A matcher variant key: wildcard or a literal.

*Source: `glotte/msg_model.blood:125`*

### `LitKind`

```blood
pub enum LitKind { … }
```

Literal kinds: quoted `|...|`, numeric token, or bare unquoted literal.

*Source: `glotte/msg_model.blood:48`*

### `MarkupKind`

```blood
pub enum MarkupKind { … }
```

Markup placeholder `{#name ...}`, `{/name}`, or `{#name /}`.

*Source: `glotte/msg_model.blood:91`*

### `Operand`

```blood
pub enum Operand { … }
```

Expression operand: a literal or a variable reference.

*Source: `glotte/msg_model.blood:60`*

### `OptValue`

```blood
pub enum OptValue { … }
```

The value of an option or attribute: literal or variable reference.

*Source: `glotte/msg_model.blood:66`*

### `PartKind`

```blood
pub enum PartKind { … }
```

What a rendered span represents.

*Source: `glotte/msg_html.blood:11`*

### `PluralKind`

```blood
pub enum PluralKind { … }
```

Cardinal (1, 2, 3) or ordinal (1st, 2nd, 3rd) plural rules.

*Source: `glotte/plural.blood:16`*

### `Arg`

```blood
pub struct Arg { … }
```

*Source: `glotte/msg_render.blood:14`*

### `Attr`

```blood
pub struct Attr { … }
```

*Source: `glotte/msg_model.blood:76`*

### `AuditFinding`

```blood
pub struct AuditFinding { … }
```

One catalogue defect found by `audit` / `audit_against`.

*Source: `glotte/catalog.blood:487`*

### `Catalog`

```blood
pub struct Catalog { … }
```

A compiled message catalogue.

`locale` / `entries` are the primary bundle (the source locale by convention);
`fallbacks` holds additional locale bundles merged via `merge_json_locale`.

*Source: `glotte/catalog.blood:64`*

### `CatalogBundle`

```blood
pub struct CatalogBundle { … }
```

One locale's sorted catalogue entries.

*Source: `glotte/catalog.blood:54`*

### `CatalogEntry`

```blood
pub struct CatalogEntry { … }
```

One compiled catalogue entry: a flattened key path and its MF2 plan.

*Source: `glotte/catalog.blood:48`*

### `Catalogue`

```blood
pub struct Catalogue { … }
```

A compiled message-resource catalogue.

*Source: `glotte/msg.blood:37`*

### `CatalogueEntry`

```blood
pub struct CatalogueEntry { … }
```

One compiled catalogue entry.

*Source: `glotte/msg.blood:31`*

### `Decl`

```blood
pub struct Decl { … }
```

*Source: `glotte/msg_model.blood:118`*

### `Expr`

```blood
pub struct Expr { … }
```

A placeholder expression: `{operand :function options attrs}`.

*Source: `glotte/msg_model.blood:82`*

### `Lit`

```blood
pub struct Lit { … }
```

*Source: `glotte/msg_model.blood:54`*

### `Markup`

```blood
pub struct Markup { … }
```

*Source: `glotte/msg_model.blood:97`*

### `Matcher`

```blood
pub struct Matcher { … }
```

*Source: `glotte/msg_model.blood:135`*

### `Message`

```blood
pub struct Message { … }
```

A parsed MessageFormat 2 message.

*Source: `glotte/msg_model.blood:147`*

### `MsgError`

```blood
pub struct MsgError { … }
```

One diagnostic with a byte span in the message source.

*Source: `glotte/msg_model.blood:22`*

### `Operands`

```blood
pub struct Operands { … }
```

CLDR plural operands derived from decimal digits (never from binary floats).

*Source: `glotte/plural.blood:23`*

### `Opt`

```blood
pub struct Opt { … }
```

*Source: `glotte/msg_model.blood:71`*

### `Part`

```blood
pub struct Part { … }
```

A span of a rendered message for native UI composition.

*Source: `glotte/msg_html.blood:4`*

### `Plan`

```blood
pub struct Plan { … }
```

A compiled message plan: source, parsed model, and validation diagnostics.

*Source: `glotte/msg_render.blood:2369`*

### `Translator`

```blood
pub struct Translator { … }
```

A locale-bound handle over a catalogue with an explicit fallback chain.

*Source: `glotte/catalog.blood:396`*

### `Variant`

```blood
pub struct Variant { … }
```

*Source: `glotte/msg_model.blood:130`*

## Constants

### `MAX_DECLS`

```blood
pub const MAX_DECLS: u64 = …
```

Maximum number of declarations a plan can evaluate into stack slots.

*Source: `glotte/msg_render.blood:4`*

### `MAX_JSON_DEPTH`

```blood
pub const MAX_JSON_DEPTH: u64 = …
```

Maximum nested-object depth accepted while flattening a JSON catalogue.

*Source: `glotte/catalog.blood:20`*

### `MAX_JSON_KEYS`

```blood
pub const MAX_JSON_KEYS: u64 = …
```

Maximum number of flattened keys accepted from one JSON document.

*Source: `glotte/catalog.blood:23`*

### `MAX_JSON_LEN`

```blood
pub const MAX_JSON_LEN: u64 = …
```

Maximum accepted JSON catalogue source length in bytes.

*Source: `glotte/catalog.blood:17`*

### `MAX_TAG`

```blood
pub const MAX_TAG: u64 = …
```

Maximum canonical tag length stored inline (a Locale is a Copy value).

*Source: `glotte/locale.blood:4`*

## Functions

### `audit`

```blood
pub fn audit(cat: Catalog, locale: glotte.locale.Locale) -> Vec<AuditFinding> { … }
```

Audit one locale bundle for empty messages and missing CLDR plural categories.

*Source: `glotte/catalog.blood:501`*

### `audit_against`

```blood
pub fn audit_against(cat: Catalog, source: Catalog, locale: glotte.locale.Locale) -> Vec<AuditFinding> { … }
```

Audit `cat` for `locale` against a source catalogue: missing keys, placeholder
drift, empty messages, and missing plural categories.

*Source: `glotte/catalog.blood:520`*

### `audit_kind_name`

```blood
pub fn audit_kind_name(k: AuditKind) -> str { … }
```

Stable kebab-case code of an audit finding kind.

*Source: `glotte/catalog.blood:477`*

### `AuditFinding.code`

```blood
pub fn AuditFinding.code(f: AuditFinding) -> str { … }
```

Convenience code for a finding.

*Source: `glotte/catalog.blood:496`*

### `best_match`

```blood
pub fn best_match(want: [Locale], supported: [Locale]) -> Match { … }
```

Best match of desired locales against supported locales.

*Source: `glotte/locale.blood:1482`*

### `best_match_prefer`

```blood
pub fn best_match_prefer(want: [Locale], supported: [Locale], prefer_same_script: bool) -> Match { … }
```

Best match of desired locales against supported locales, honoring script preference.

*Source: `glotte/locale.blood:1454`*

### `canonicalize`

```blood
pub fn canonicalize(l: Locale) -> Locale { … }
```

Canonicalize a parsed locale (aliases, canonical extension ordering).

*Source: `glotte/locale.blood:842`*

### `Catalog.from_json`

```blood
pub fn Catalog.from_json(locale: glotte.locale.Locale, src: str) -> Catalog fails { … }
```

Parse a nested JSON object of MF2 message strings into a catalogue for `locale`.

*Source: `glotte/catalog.blood:84`*

### `Catalog.has`

```blood
pub fn Catalog.has(cat: Catalog, key: str) -> bool { … }
```

True when `key` exists in the catalogue's primary bundle.

*Source: `glotte/catalog.blood:179`*

### `Catalog.has_in`

```blood
pub fn Catalog.has_in(cat: Catalog, key: str, loc: glotte.locale.Locale) -> bool { … }
```

True when `key` exists in the exact locale bundle (no fallback walk).

*Source: `glotte/catalog.blood:187`*

### `Catalog.insert`

```blood
pub fn Catalog.insert(mut c: Catalog, key: str, src: str) -> () { … }
```

Insert or override one MF2 message in the primary bundle.

*Source: `glotte/catalog.blood:148`*

### `Catalog.lookup_source`

```blood
pub fn Catalog.lookup_source(cat: Catalog, key: str, loc: glotte.locale.Locale) -> Option<str> { … }
```

The source text of `key` for `loc`, if present (exact bundle only).

*Source: `glotte/catalog.blood:192`*

### `Catalog.merge_json`

```blood
pub fn Catalog.merge_json(mut c: Catalog, src: str) -> () fails { … }
```

Merge a nested JSON catalogue into the catalogue's primary locale, overriding
existing keys and inserting new ones in sorted order.

*Source: `glotte/catalog.blood:97`*

### `Catalog.merge_json_locale`

```blood
pub fn Catalog.merge_json_locale(mut c: Catalog, locale: glotte.locale.Locale, src: str) -> () fails { … }
```

Method alias for merging an additional locale bundle.

*Source: `glotte/catalog.blood:143`*

### `Catalog.new`

```blood
pub fn Catalog.new(locale: glotte.locale.Locale) -> Catalog { … }
```

Create an empty catalogue whose primary bundle is `locale`.

*Source: `glotte/catalog.blood:73`*

### `Catalog.render`

```blood
pub fn Catalog.render(cat: Catalog, key: str, args: [glotte.msg.Arg], loc: glotte.locale.Locale, mut out: std.bytes.Bytes, mut errs: Vec<glotte.msg.MsgError>) -> bool { … }
```

Method form of `render_catalog`.

*Source: `glotte/catalog.blood:174`*

### `Catalogue.render`

```blood
pub fn Catalogue.render(cat: Catalogue, key: str, args: [Arg], loc: glotte.locale.Locale, mut out: std.bytes.Bytes, mut errs: Vec<MsgError>) -> bool { … }
```

Method form of `render_catalogue`.

*Source: `glotte/msg.blood:183`*

### `categories`

```blood
pub fn categories(loc: glotte.locale.Locale, kind: PluralKind) -> u32 { … }
```

Category bitmask supported by a locale for the given plural kind.

*Source: `glotte/plural.blood:56`*

### `category`

```blood
pub fn category(loc: glotte.locale.Locale, value: decimal.Decimal, kind: PluralKind) -> Category { … }
```

Select the plural category for a decimal value.

*Source: `glotte/plural.blood:61`*

### `category_i64`

```blood
pub fn category_i64(loc: glotte.locale.Locale, value: i64, kind: PluralKind) -> Category { … }
```

Select the plural category for an integer value.

*Source: `glotte/plural.blood:66`*

### `category_index`

```blood
pub fn category_index(c: Category) -> u8 { … }
```

*Source: `glotte/plural.blood:287`*

### `category_name`

```blood
pub fn category_name(c: Category) -> str { … }
```

Human-readable category name used by message selectors and fixtures.

*Source: `glotte/plural.blood:44`*

### `category_operands`

```blood
pub fn category_operands(loc: glotte.locale.Locale, ops: Operands, kind: PluralKind) -> Category { … }
```

Select the plural category for pre-computed operands (component formatting, tests).

*Source: `glotte/plural.blood:97`*

### `category_u64`

```blood
pub fn category_u64(loc: glotte.locale.Locale, value: u64, kind: PluralKind) -> Category { … }
```

Select the plural category for an unsigned integer value.

*Source: `glotte/plural.blood:77`*

### `chain`

```blood
pub fn chain(l: Locale) -> Vec<Locale> { … }
```

Pre-resolved vertical fallback chain for a locale.

*Source: `glotte/locale.blood:1231`*

### `check_calendar`

```blood
pub fn check_calendar(l: Locale) -> bool { … }
```

True when the locale's `-u-ca-` calendar is supported (or absent).
ISO/Gregorian calendars (`gregory`, `iso8601`, `iso`) are accepted.

*Source: `glotte/locale.blood:591`*

### `compare`

```blood
pub fn compare(c: Collator, a: str, b: str) -> Ordering { … }
```

Compare two strings using the collator's default options (tertiary, non-ignorable).

*Source: `glotte/collate.blood:1018`*

### `compare_with`

```blood
pub fn compare_with(c: Collator, a: str, b: str, o: CollateOptions) -> Ordering { … }
```

Compare two strings with explicit options.

*Source: `glotte/collate.blood:1138`*

### `compile`

```blood
pub fn compile(src: str) -> Plan { … }
```

Parse and validate a message into a renderable plan.

*Source: `glotte/msg_render.blood:2379`*

### `compile_catalogue`

```blood
pub fn compile_catalogue(src: str, locale: glotte.locale.Locale) -> Catalogue { … }
```

Parse and compile a W3C message resource catalogue into plans.

*Source: `glotte/msg.blood:123`*

### `currency_name`

```blood
pub fn currency_name(code: str, loc: glotte.locale.Locale, mut out: std.bytes.Bytes) -> bool { … }
```

Write the localized currency display name for `code` into `out`. Returns false when unknown.

*Source: `glotte/display.blood:132`*

### `currency_symbol`

```blood
pub fn currency_symbol(code: str, loc: glotte.locale.Locale, mut out: std.bytes.Bytes) -> bool { … }
```

Write the localized currency symbol for `code` into `out`. Returns false when unknown.

*Source: `glotte/display.blood:147`*

### `equal`

```blood
pub fn equal(a: Locale, b: Locale) -> bool { … }
```

Compare two locales byte-for-byte.

*Source: `glotte/locale.blood:2684`*

### `error_name`

```blood
pub fn error_name(e: CatalogError) -> str { … }
```

Stable kebab-case code of a catalogue loading error.

*Source: `glotte/catalog.blood:36`*

### `error_name`

```blood
pub fn error_name(k: ErrorType) -> str { … }
```

The wire/name spelling of an error type.

*Source: `glotte/msg_model.blood:29`*

### `escape_html_into`

```blood
pub fn escape_html_into(mut out: std.bytes.Bytes, s: str) { … }
```

Append `s` to `out` with HTML metacharacters escaped (`&`, `<`, `>`, `"`, `'`).

*Source: `glotte/msg_html.blood:18`*

### `extension`

```blood
pub fn extension(l: Locale, key: str) -> str { … }
```

*Source: `glotte/locale.blood:552`*

### `for_locale`

```blood
pub fn for_locale(l: glotte.locale.Locale) -> Collator { … }
```

Pick the baked collation for a locale, falling back to root.

Unicode extension behavior:
- `-u-kn` / `-u-kn-true` enables numeric ordering on the returned collator.
- `-u-co-standard` (or absent) uses the locale's baked standard tailoring.
- `-u-co-phonebook` and `-u-co-traditional` are recognized but not baked, so
  they fall back to root; any other `-u-co-` value also falls back to root.

*Source: `glotte/collate.blood:59`*

### `format`

```blood
pub fn format(date: std.time.Date, loc: glotte.locale.Locale, style: DateStyle, mut out: std.bytes.Bytes) { … }
```

Format a civil date with a CLDR date style, writing into `out`.

*Source: `glotte/date.blood:41`*

### `format`

```blood
pub fn format(items: [str], loc: glotte.locale.Locale, kind: ListKind, mut out: std.bytes.Bytes) { … }
```

Format `items` with the standard length variant.

*Source: `glotte/list.blood:20`*

### `format`

```blood
pub fn format(d: decimal.Decimal, loc: glotte.locale.Locale, o: NumberOptions, mut out: std.bytes.Bytes) { … }
```

Format a decimal value into the caller's byte buffer, zero-alloc.

*Source: `glotte/num.blood:108`*

### `format_bytes`

```blood
pub fn format_bytes(value: u64, loc: glotte.locale.Locale, binary: bool, mut out: std.bytes.Bytes) { … }
```

Format a byte count with SI (1000) or IEC (1024) scaling, zero-alloc.

*Source: `glotte/num.blood:301`*

### `format_currency_minor`

```blood
pub fn format_currency_minor( minor: i64, currency: str, loc: glotte.locale.Locale, style: CurrencyStyle, mut out: std.bytes.Bytes, ) { … }
```

Format a signed amount given in the currency's minor unit, zero-alloc.

*Source: `glotte/num.blood:230`*

### `format_datetime`

```blood
pub fn format_datetime(dt: std.time.DateTime, zone_id: str, offset_minutes: i32, loc: glotte.locale.Locale, skeleton: str, mut out: std.bytes.Bytes) -> bool { … }
```

Format a date-time with a CLDR skeleton and an explicit time zone. Patterns with a
zone field (`z`, `zzzz`, `v`, `vvvv`) include the zone display name; skeletons without
a zone field format like `format_skeleton_time`. Returns `false` for an unknown skeleton.

*Source: `glotte/date.blood:138`*

### `format_i64`

```blood
pub fn format_i64(n: i64, loc: glotte.locale.Locale, o: NumberOptions, mut out: std.bytes.Bytes) { … }
```

Format a signed 64-bit integer.

*Source: `glotte/num.blood:79`*

### `format_i64_str`

```blood
pub fn format_i64_str(n: i64, loc: glotte.locale.Locale, o: NumberOptions) -> str { … }
```

Convenience wrapper: format an integer to a fresh string.

*Source: `glotte/num.blood:156`*

### `format_interval`

```blood
pub fn format_interval(start: std.time.Date, end: std.time.Date, loc: glotte.locale.Locale, style: DateStyle, mut out: std.bytes.Bytes) -> bool { … }
```

Format a date interval with a CLDR date style. Uses the locale's interval pattern for
the greatest differing field (year, month, day) when available; otherwise writes the
formatted start and end separated by the locale's interval fallback. Equal endpoints
format as a single date.

*Source: `glotte/date.blood:66`*

### `format_pattern`

```blood
pub fn format_pattern(dt: std.time.DateTime, zone_id: str, offset_minutes: i32, loc: glotte.locale.Locale, pattern: str, mut out: std.bytes.Bytes) { … }
```

Format a date-time with a custom CLDR pattern. Zone fields `z`/`v` render short zone
names, `zzzz`/`vvvv` long zone names, and `Z`/`O`/`X`/`x` numeric offsets.

*Source: `glotte/date.blood:153`*

### `format_relative`

```blood
pub fn format_relative(delta: i64, unit: RelativeUnit, loc: glotte.locale.Locale, mut out: std.bytes.Bytes) { … }
```

Format a signed relative amount (`delta` units from now; negative is past, positive future).

*Source: `glotte/date.blood:159`*

### `format_skeleton`

```blood
pub fn format_skeleton(date: std.time.Date, loc: glotte.locale.Locale, skeleton: str, mut out: std.bytes.Bytes) -> bool { … }
```

Format a date with a CLDR skeleton (for example `yMMMd`, `yMMMEd`, `yMd`, `MMMEd`).
Returns `true` when the skeleton resolved to a pattern; time fields use midnight.

*Source: `glotte/date.blood:53`*

### `format_skeleton_interval`

```blood
pub fn format_skeleton_interval(start: std.time.Date, end: std.time.Date, loc: glotte.locale.Locale, skeleton: str, mut out: std.bytes.Bytes) -> bool { … }
```

Format a date interval with a CLDR skeleton (for example `yMMMd`). Uses the locale's
interval pattern for the greatest differing field (year, month, day) when available;
otherwise writes the formatted start and end separated by the locale's interval
fallback. Equal endpoints format as a single date. Returns `false` for an unknown
skeleton.

*Source: `glotte/date.blood:88`*

### `format_skeleton_time`

```blood
pub fn format_skeleton_time(dt: std.time.DateTime, loc: glotte.locale.Locale, skeleton: str, mut out: std.bytes.Bytes) -> bool { … }
```

Format a date-time with a CLDR skeleton; supports time skeletons such as `Hm` and `Hms`.

*Source: `glotte/date.blood:58`*

### `format_str`

```blood
pub fn format_str(d: decimal.Decimal, loc: glotte.locale.Locale, o: NumberOptions) -> str { … }
```

Convenience wrapper: format a decimal to a fresh string.

*Source: `glotte/num.blood:170`*

### `format_time`

```blood
pub fn format_time(dt: std.time.DateTime, loc: glotte.locale.Locale, skeleton: str, mut out: std.bytes.Bytes) -> bool { … }
```

Format a time with a CLDR time skeleton (for example `Hm`, `Hms`, `hm`, `hms`, `Hmv`).
Respects the locale's `-u-hc-` hour-cycle extension (`h12`, `h23`, `h11`, `h24`).
Time zone fields are omitted. Returns `false` for an unknown skeleton.

*Source: `glotte/date.blood:108`*

### `format_u64`

```blood
pub fn format_u64(n: u64, loc: glotte.locale.Locale, o: NumberOptions, mut out: std.bytes.Bytes) { … }
```

Format an unsigned 64-bit integer.

*Source: `glotte/num.blood:97`*

### `format_u64_str`

```blood
pub fn format_u64_str(n: u64, loc: glotte.locale.Locale, o: NumberOptions) -> str { … }
```

Convenience wrapper: format an unsigned integer to a fresh string.

*Source: `glotte/num.blood:163`*

### `format_unit`

```blood
pub fn format_unit( d: decimal.Decimal, loc: glotte.locale.Locale, o: NumberOptions, unit_id: str, mut out: std.bytes.Bytes, ) { … }
```

Format a decimal in a CLDR unit (short form), zero-alloc.

*Source: `glotte/num.blood:177`*

### `format_with`

```blood
pub fn format_with(items: [str], loc: glotte.locale.Locale, kind: ListKind, length: ListLength, mut out: std.bytes.Bytes) { … }
```

Format `items` with a CLDR list pattern, writing into `out`.

*Source: `glotte/list.blood:25`*

### `format_zone`

```blood
pub fn format_zone(zone_id: str, offset_minutes: i32, loc: glotte.locale.Locale, style: ZoneStyle, mut out: std.bytes.Bytes) -> bool { … }
```

Format a time zone display name for a resolved zone. The caller resolves `zone_id`
(canonical IANA id) and `offset_minutes` (east of UTC, positive). Long and Short use
the baked CLDR standard name when known, then the generic name, then the locale's
GMT/UTC offset format. Offset always uses the offset format. Returns `true` when a
baked name was written; `false` when it fell back to an offset.

*Source: `glotte/date.blood:125`*

### `from_env`

```blood
pub fn from_env(env: [str]) -> Option<Locale> { … }
```

Detect a locale from POSIX environment entries (`KEY=VALUE` pairs).
Precedence: LC_ALL, then LC_MESSAGES, then LANG. `C`/`POSIX` yield `.None`.

*Source: `glotte/locale.blood:2788`*

### `from_json`

```blood
pub fn from_json(locale: glotte.locale.Locale, src: str) -> Catalog fails { … }
```

Free-function form of `Catalog.from_json`.

*Source: `glotte/catalog.blood:91`*

### `has_extension`

```blood
pub fn has_extension(l: Locale, key: str) -> bool { … }
```

*Source: `glotte/locale.blood:580`*

### `import_fluent`

```blood
pub fn import_fluent(src: str) -> str { … }
```

Import a basic Fluent source (message = pattern, `{$var}` placeables) as message resource text.

*Source: `glotte/msg_import.blood:605`*

### `import_mf1`

```blood
pub fn import_mf1(src: str) -> str { … }
```

Import an ICU MessageFormat 1 source (simple args, plural, select) as message resource text.

*Source: `glotte/msg_import.blood:290`*

### `import_po`

```blood
pub fn import_po(src: str) -> str { … }
```

Import gettext PO entries as message resource text.

*Source: `glotte/msg_import.blood:480`*

### `is_rtl`

```blood
pub fn is_rtl(l: Locale) -> bool { … }
```

True when the locale reads right-to-left.

*Source: `glotte/locale.blood:2727`*

### `language`

```blood
pub fn language(l: Locale) -> str { … }
```

*Source: `glotte/locale.blood:511`*

### `language_name`

```blood
pub fn language_name(code: str, loc: glotte.locale.Locale, mut out: std.bytes.Bytes) -> bool { … }
```

Write the localized language name for `code` into `out`. Returns false when unknown.

*Source: `glotte/display.blood:87`*

### `match_accept`

```blood
pub fn match_accept(header: str, supported: [Locale]) -> Locale { … }
```

Pick the best supported locale for an Accept-Language header.
Entries with q=0 exclude their range, `*` matches anything, malformed entries are ignored.

*Source: `glotte/locale.blood:2617`*

### `maximize`

```blood
pub fn maximize(l: Locale) -> Locale { … }
```

Add likely script and region subtags.

*Source: `glotte/locale.blood:1074`*

### `merge_json_locale`

```blood
pub fn merge_json_locale(mut c: Catalog, locale: glotte.locale.Locale, src: str) -> () fails { … }
```

Merge a nested JSON catalogue into `locale` (the primary bundle or an
additional fallback locale bundle), overriding existing keys.

*Source: `glotte/catalog.blood:104`*

### `message_arg_names`

```blood
pub fn message_arg_names(m: glotte.msg.Message) -> Vec<str> { … }
```

External argument names referenced by a message, sorted and deduplicated.
Local declarations are excluded; inputs and direct references are included.

*Source: `glotte/catalog.blood:732`*

### `minimize`

```blood
pub fn minimize(l: Locale) -> Locale { … }
```

Remove redundant likely script and region subtags.

*Source: `glotte/locale.blood:1151`*

### `negotiate_filter`

```blood
pub fn negotiate_filter(header: str, supported: [Locale]) -> Vec<Locale> { … }
```

RFC 4647 filtering: every supported locale matched by an acceptable range,
ordered by range priority then by supported order.

*Source: `glotte/locale.blood:2561`*

### `negotiate_lookup`

```blood
pub fn negotiate_lookup(header: str, supported: [Locale]) -> Option<Locale> { … }
```

RFC 4647 lookup: pick the first supported locale for the highest-priority range,
truncating the requested range one subtag at a time until it matches.

*Source: `glotte/locale.blood:2514`*

### `nfc`

```blood
pub fn nfc(s: str) -> str { … }
```

Return the NFC-normalized form of a string.

*Source: `glotte/msg_nfc.blood:91`*

### `nfc_eq`

```blood
pub fn nfc_eq(a: str, b: str) -> bool { … }
```

True when two strings are equal after NFC normalization.

*Source: `glotte/msg_nfc.blood:135`*

### `operands`

```blood
pub fn operands(x: decimal.Decimal) -> Operands { … }
```

Derive plural operands from a decimal value.

*Source: `glotte/plural.blood:109`*

### `operands_i64`

```blood
pub fn operands_i64(value: i64) -> Operands { … }
```

Derive plural operands from a signed integer (sign is ignored).

*Source: `glotte/plural.blood:153`*

### `operands_scaled`

```blood
pub fn operands_scaled(from: i64, pow10: i64) -> Operands { … }
```

Derive plural operands for a `from * 10^pow10` decimal (fixture helper).

*Source: `glotte/plural.blood:233`*

### `operands_str`

```blood
pub fn operands_str(s: str) -> Operands { … }
```

Derive plural operands from a decimal literal string, including an optional `e`/`c` exponent.

*Source: `glotte/plural.blood:164`*

### `operands_u64`

```blood
pub fn operands_u64(value: u64) -> Operands { … }
```

Derive plural operands from an unsigned integer.

*Source: `glotte/plural.blood:117`*

### `parse`

```blood
pub fn parse(s: str) -> Locale fails { … }
```

Parse a locale tag into its canonical form.

*Source: `glotte/locale.blood:260`*

### `parse`

```blood
pub fn parse(src: str) -> (Option<Message>, Option<MsgError>) { … }
```

*Source: `glotte/msg_parse.blood:540`*

### `parse_posix`

```blood
pub fn parse_posix(raw: str) -> Option<Locale> { … }
```

Parse a POSIX locale name such as `fr_FR.UTF-8@euro` into a locale.
Encoding (`.UTF-8`) and modifier (`@euro`) are stripped; `_` becomes `-`.

*Source: `glotte/locale.blood:2748`*

### `push_cp`

```blood
pub fn push_cp(mut out: std.bytes.Bytes, cp: u32) { … }
```

Append a code point in UTF-8 to a Bytes buffer.

*Source: `glotte/msg_nfc.blood:37`*

### `r#region`

```blood
pub fn r#region(l: Locale) -> str { … }
```

*Source: `glotte/locale.blood:521`*

### `region_name`

```blood
pub fn region_name(code: str, loc: glotte.locale.Locale, mut out: std.bytes.Bytes) -> bool { … }
```

Write the localized region name for `code` into `out`. Returns false when unknown.

*Source: `glotte/display.blood:102`*

### `render`

```blood
pub fn render(plan: Plan, args: [Arg], loc: glotte.locale.Locale, mut out: std.bytes.Bytes) -> Option<MsgError> { … }
```

Render a compiled plan; returns the first diagnostic when any occurred.

*Source: `glotte/msg_render.blood:2481`*

### `render_catalog`

```blood
pub fn render_catalog(cat: Catalog, key: str, args: [glotte.msg.Arg], loc: glotte.locale.Locale, mut out: std.bytes.Bytes, mut errs: Vec<glotte.msg.MsgError>) -> bool { … }
```

Render a catalogue entry by key for `loc`, walking the locale fallback chain
and finally the catalogue's primary bundle. Returns false when the key is
missing everywhere.

*Source: `glotte/catalog.blood:161`*

### `render_catalogue`

```blood
pub fn render_catalogue(cat: Catalogue, key: str, args: [Arg], loc: glotte.locale.Locale, mut out: std.bytes.Bytes, mut errs: Vec<MsgError>) -> bool { … }
```

Render a catalogue entry by key; returns false when the key is missing.

*Source: `glotte/msg.blood:172`*

### `render_diag`

```blood
pub fn render_diag(plan: Plan, args: [Arg], loc: glotte.locale.Locale, mut out: std.bytes.Bytes, mut errs: Vec<MsgError>) { … }
```

Render a compiled plan, collecting every diagnostic.

*Source: `glotte/msg_render.blood:2491`*

### `render_diag_bidi`

```blood
pub fn render_diag_bidi(plan: Plan, args: [Arg], loc: glotte.locale.Locale, isolate: bool, mut out: std.bytes.Bytes, mut errs: Vec<MsgError>) { … }
```

Render a plan with explicit bidi isolation (FSI/PDI wrappers) for string values.

*Source: `glotte/msg_render.blood:2496`*

### `render_html`

```blood
pub fn render_html(plan: Plan, args: [Arg], loc: glotte.locale.Locale, mut out: std.bytes.Bytes) -> Option<MsgError> { … }
```

Render a compiled plan as XSS-safe HTML: literal text and argument values are escaped,
markup maps to a whitelist (`bold`→`strong`, `italic`→`em`, `underline`→`u`, `code`→`code`,
`link`→`a` with escaped `href`), and unknown markup renders as its children.

*Source: `glotte/msg_html.blood:218`*

### `render_parts`

```blood
pub fn render_parts(plan: Plan, args: [Arg], loc: glotte.locale.Locale, mut parts: Vec<Part>) -> Option<MsgError> { … }
```

Decompose a rendered message into spans: literal text, argument values, and markup tags
(rendered as their whitelisted HTML tag text). Diagnostics match `render`.

*Source: `glotte/msg_html.blood:206`*

### `render_source`

```blood
pub fn render_source(src: str, args: [Arg], loc: glotte.locale.Locale, mut out: std.bytes.Bytes) -> Option<MsgError> { … }
```

Parse, validate, and render a message source in one step.

*Source: `glotte/msg_render.blood:2501`*

### `render_source_html`

```blood
pub fn render_source_html(src: str, args: [Arg], loc: glotte.locale.Locale, mut out: std.bytes.Bytes) -> Option<MsgError> { … }
```

Parse, validate, and HTML-render a message source in one step.

*Source: `glotte/msg_html.blood:238`*

### `require_calendar`

```blood
pub fn require_calendar(l: Locale) -> Option<Error> { … }
```

Return `.Some(.UnsupportedCalendar)` when `-u-ca-` names a non-Gregorian calendar.

*Source: `glotte/locale.blood:597`*

### `root`

```blood
pub fn root() -> Collator { … }
```

The root (und-u-co-standard) collator.

*Source: `glotte/collate.blood:40`*

### `root`

```blood
pub fn root() -> Locale { … }
```

The root locale (empty tag).

*Source: `glotte/locale.blood:41`*

### `script`

```blood
pub fn script(l: Locale) -> str { … }
```

*Source: `glotte/locale.blood:516`*

### `script_name`

```blood
pub fn script_name(code: str, loc: glotte.locale.Locale, mut out: std.bytes.Bytes) -> bool { … }
```

Write the localized script name for `code` into `out`. Returns false when unknown.

*Source: `glotte/display.blood:117`*

### `serialize_expr`

```blood
pub fn serialize_expr(e: Expr) -> str { … }
```

Serialize an expression back to source.

*Source: `glotte/msg_model.blood:221`*

### `serialize_item`

```blood
pub fn serialize_item(i: Item) -> str { … }
```

Serialize one pattern item.

*Source: `glotte/msg_model.blood:258`*

### `serialize_lit`

```blood
pub fn serialize_lit(l: Lit) -> str { … }
```

Serialize a literal back to source.

*Source: `glotte/msg_model.blood:181`*

### `serialize_message`

```blood
pub fn serialize_message(m: Message) -> str { … }
```

Serialize a parsed message back to canonical MF2 source.

*Source: `glotte/msg_model.blood:335`*

### `serialize_opt_value`

```blood
pub fn serialize_opt_value(v: OptValue) -> str { … }
```

Serialize an operand value.

*Source: `glotte/msg_model.blood:192`*

### `serialize_pattern`

```blood
pub fn serialize_pattern(items: Vec<Item>) -> str { … }
```

Serialize a pattern to source.

*Source: `glotte/msg_model.blood:271`*

### `sort`

```blood
pub fn sort(c: Collator, mut xs: Vec<str>) { … }
```

Sort a list of strings in place using the collator.

*Source: `glotte/collate.blood:1294`*

### `sort_key`

```blood
pub fn sort_key(c: Collator, s: str, mut key: std.bytes.Bytes) { … }
```

Write a binary sort key for `s` into `key` (which is cleared first).

*Source: `glotte/collate.blood:1151`*

### `sort_key_with`

```blood
pub fn sort_key_with(c: Collator, s: str, o: CollateOptions, mut key: std.bytes.Bytes) { … }
```

Write a binary sort key for `s` with explicit options into `key` (cleared first).

With numeric ordering enabled (via `o.numeric` or the collator's `-u-kn`), digit
runs are encoded so the key order matches `compare_with`.

*Source: `glotte/collate.blood:1216`*

### `text_direction`

```blood
pub fn text_direction(l: Locale) -> Direction { … }
```

Text flow direction: an explicit script wins, then the language list,
then the likely script from CLDR likely-subtags data.

*Source: `glotte/locale.blood:2709`*

### `to_str`

```blood
pub fn to_str(l: Locale) -> str { … }
```

Return a rendered string of the canonical tag.

*Source: `glotte/locale.blood:450`*

### `Translator.has`

```blood
pub fn Translator.has(tr: Translator, key: str) -> bool { … }
```

True when `key` resolves in any locale of the fallback chain.

*Source: `glotte/catalog.blood:421`*

### `Translator.new`

```blood
pub fn Translator.new(locale: glotte.locale.Locale, catalog: Catalog) -> Translator { … }
```

Create a translator for `locale`, defaulting to `glotte.locale.chain(locale)`.

*Source: `glotte/catalog.blood:403`*

### `Translator.render`

```blood
pub fn Translator.render(tr: Translator, key: str, args: [glotte.msg.Arg], mut out: std.bytes.Bytes) -> Option<glotte.msg.MsgError> { … }
```

Render `key` into `out`, returning the first message diagnostic when any
occurred. A missing key writes nothing and returns `.None`; use `has` or
`render_diag` (bool) when absence matters.

*Source: `glotte/catalog.blood:444`*

### `Translator.render_diag`

```blood
pub fn Translator.render_diag(tr: Translator, key: str, args: [glotte.msg.Arg], mut out: std.bytes.Bytes, mut errs: Vec<glotte.msg.MsgError>) -> bool { … }
```

Render `key`, walking the fallback chain; returns false when the key is
missing everywhere. Diagnostics are appended to `errs`.

*Source: `glotte/catalog.blood:432`*

### `Translator.render_to_string`

```blood
pub fn Translator.render_to_string(tr: Translator, key: str, args: [glotte.msg.Arg]) -> Option<str> { … }
```

Render `key` to an owned string, returning `.None` when missing or when a
diagnostic was produced.

*Source: `glotte/catalog.blood:455`*

### `Translator.with_fallback`

```blood
pub fn Translator.with_fallback(locale: glotte.locale.Locale, catalog: Catalog, fallback: [glotte.locale.Locale]) -> Translator { … }
```

Create a translator with an explicit ordered fallback chain.

*Source: `glotte/catalog.blood:412`*

### `utf8_at`

```blood
pub fn utf8_at(s: str, at: u64) -> (u32, u64) { … }
```

Decode the UTF-8 scalar starting at `at`, returning (code point, byte length).

*Source: `glotte/msg_nfc.blood:4`*

### `validate`

```blood
pub fn validate(m: Message) -> Vec<MsgError> { … }
```

Validate a parsed message, returning all data-model diagnostics.

*Source: `glotte/msg_validate.blood:116`*

### `with_currency`

```blood
pub fn with_currency(o: NumberOptions, code: str) -> NumberOptions { … }
```

Return options with the currency code set (up to three ASCII bytes).

*Source: `glotte/num.blood:49`*

### `with_unit`

```blood
pub fn with_unit(o: NumberOptions, id: str) -> NumberOptions { … }
```

Return options with a CLDR unit identifier such as `length-kilometer`.

*Source: `glotte/num.blood:63`*

### `with_unit_long`

```blood
pub fn with_unit_long(o: NumberOptions, id: str) -> NumberOptions { … }
```

Return options with the long-form unit pattern selected.

*Source: `glotte/num.blood:72`*
