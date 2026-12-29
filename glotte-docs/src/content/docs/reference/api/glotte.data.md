---
title: "glotte.data"
description: "Public API of glotte.data."
type: reference
sidebar:
  order: 102
---
Public API of the `glotte.data` package.

Source: [`glotte.data/`](https://github.com/elcoosp/glotte/tree/main/glotte.data)

## Types

### `CompactPattern`

```blood
pub struct CompactPattern { … }
```

*Source: `glotte.data/num_data.blood:216467`*

### `Pair`

```blood
pub struct Pair { … }
```

A sorted key/value pair used by the locale tables.

*Source: `glotte.data/locale_data.blood:5`*

### `UnitPattern`

```blood
pub struct UnitPattern { … }
```

*Source: `glotte.data/num_data.blood:1817661`*

## Constants

### `BIT_FEW`

```blood
pub const BIT_FEW: u32 = …
```

*Source: `glotte.data/plural_data.blood:7`*

### `BIT_MANY`

```blood
pub const BIT_MANY: u32 = …
```

*Source: `glotte.data/plural_data.blood:8`*

### `BIT_ONE`

```blood
pub const BIT_ONE: u32 = …
```

*Source: `glotte.data/plural_data.blood:5`*

### `BIT_OTHER`

```blood
pub const BIT_OTHER: u32 = …
```

*Source: `glotte.data/plural_data.blood:9`*

### `BIT_TWO`

```blood
pub const BIT_TWO: u32 = …
```

*Source: `glotte.data/plural_data.blood:6`*

### `BIT_ZERO`

```blood
pub const BIT_ZERO: u32 = …
```

Category bit masks (variant order: Zero, One, Two, Few, Many, Other).

*Source: `glotte.data/plural_data.blood:4`*

### `COMPACT_BUCKETS`

```blood
pub const COMPACT_BUCKETS: u64 = …
```

*Source: `glotte.data/num_data.blood:402`*

### `CURRENCY_COUNT`

```blood
pub const CURRENCY_COUNT: u64 = …
```

*Source: `glotte.data/num_data.blood:63588`*

### `LANGUAGE_ALIASES`

```blood
pub const LANGUAGE_ALIASES: [Pair; 502] = …
```

*Source: `glotte.data/locale_data.blood:10`*

### `LIKELY_SUBTAGS`

```blood
pub const LIKELY_SUBTAGS: [Pair; 7868] = …
```

*Source: `glotte.data/locale_data.blood:1167`*

### `LOCALE_COUNT`

```blood
pub const LOCALE_COUNT: u64 = …
```

*Source: `glotte.data/num_data.blood:401`*

### `PARENT_LOCALES`

```blood
pub const PARENT_LOCALES: [Pair; 198] = …
```

*Source: `glotte.data/locale_data.blood:9038`*

### `SCRIPT_ALIASES`

```blood
pub const SCRIPT_ALIASES: [Pair; 1] = …
```

*Source: `glotte.data/locale_data.blood:515`*

### `TERRITORY_ALIASES`

```blood
pub const TERRITORY_ALIASES: [Pair; 640] = …
```

*Source: `glotte.data/locale_data.blood:519`*

### `UNIT_COUNT`

```blood
pub const UNIT_COUNT: u64 = …
```

*Source: `glotte.data/num_data.blood:403`*

### `VARIANT_ALIASES`

```blood
pub const VARIANT_ALIASES: [Pair; 2] = …
```

*Source: `glotte.data/locale_data.blood:1162`*

## Functions

### `accounting_has`

```blood
pub fn accounting_has(i: u64) -> bool { … }
```

*Source: `glotte.data/num_data.blood:63700`*

### `accounting_prefix`

```blood
pub fn accounting_prefix(i: u64) -> str { … }
```

*Source: `glotte.data/num_data.blood:63692`*

### `accounting_suffix`

```blood
pub fn accounting_suffix(i: u64) -> str { … }
```

*Source: `glotte.data/num_data.blood:63696`*

### `ascii_ce`

```blood
pub fn ascii_ce(cp: u32) -> u32 { … }
```

Packed CE for an ASCII code point (0..127) under the root table.

*Source: `glotte.data/collate_data.blood:107`*

### `astral_rec`

```blood
pub fn astral_rec(cp: u32) -> u32 { … }
```

Packed 24-bit record for an astral code point, or 0 when absent.

*Source: `glotte.data/collate_data.blood:112`*

### `bmp_rec`

```blood
pub fn bmp_rec(cp: u32) -> u32 { … }
```

Packed 24-bit record for a BMP code point: ce_off (u16), count (7 bits), contraction flag (bit 7).

*Source: `glotte.data/collate_data.blood:102`*

### `ccc_count`

```blood
pub fn ccc_count() -> u64 { … }
```

Number of nonzero combining-class ranges.

*Source: `glotte.data/collate_data.blood:143`*

### `ccc_end`

```blood
pub fn ccc_end(i: u64) -> u32 { … }
```

*Source: `glotte.data/collate_data.blood:151`*

### `ccc_map`

```blood
pub fn ccc_map(cp: u32) -> u8 { … }
```

Direct combining class for cp in 0x0300..0x0370.

*Source: `glotte.data/collate_data.blood:186`*

### `ccc_start`

```blood
pub fn ccc_start(i: u64) -> u32 { … }
```

*Source: `glotte.data/collate_data.blood:147`*

### `ccc_val`

```blood
pub fn ccc_val(i: u64) -> u8 { … }
```

*Source: `glotte.data/collate_data.blood:155`*

### `ce_at`

```blood
pub fn ce_at(i: u64) -> u32 { … }
```

Raw packed collation element at index i.

*Source: `glotte.data/collate_data.blood:97`*

### `ce_count`

```blood
pub fn ce_count() -> u64 { … }
```

Number of packed collation elements.

*Source: `glotte.data/collate_data.blood:92`*

### `cldr_version`

```blood
pub fn cldr_version() -> str { … }
```

*Source: `glotte.data/version.blood:3`*

### `compact_pattern`

```blood
pub fn compact_pattern(locale: u64, long: bool, bucket: u64, cat: u64) -> CompactPattern { … }
```

*Source: `glotte.data/num_data.blood:216474`*

### `contraction_count`

```blood
pub fn contraction_count() -> u64 { … }
```

Number of contraction entries.

*Source: `glotte.data/collate_data.blood:123`*

### `contraction_cp`

```blood
pub fn contraction_cp(i: u64, slot: u64) -> u32 { … }
```

Codepoint of contraction i, slot 0..2 (0 if unused).

*Source: `glotte.data/collate_data.blood:128`*

### `contraction_len`

```blood
pub fn contraction_len(i: u64) -> u32 { … }
```

CE count of contraction i.

*Source: `glotte.data/collate_data.blood:138`*

### `contraction_off`

```blood
pub fn contraction_off(i: u64) -> u32 { … }
```

Start CE index of contraction i.

*Source: `glotte.data/collate_data.blood:133`*

### `currency_code_before`

```blood
pub fn currency_code_before(i: u64) -> bool { … }
```

*Source: `glotte.data/num_data.blood:63680`*

### `currency_digits`

```blood
pub fn currency_digits(i: u64) -> u64 { … }
```

*Source: `glotte.data/num_data.blood:63722`*

### `currency_lookup`

```blood
pub fn currency_lookup(code: str) -> u64 { … }
```

*Source: `glotte.data/num_data.blood:63704`*

### `currency_max_fraction`

```blood
pub fn currency_max_fraction(i: u64) -> u64 { … }
```

*Source: `glotte.data/num_data.blood:63688`*

### `currency_min_fraction`

```blood
pub fn currency_min_fraction(i: u64) -> u64 { … }
```

*Source: `glotte.data/num_data.blood:63684`*

### `currency_name`

```blood
pub fn currency_name(locale_i: u64, code: str) -> Option<str> { … }
```

Look up `code` in the baked table for locale index `locale_i`.

*Source: `glotte.data/display_data.blood:364657`*

### `currency_prefix`

```blood
pub fn currency_prefix(i: u64) -> str { … }
```

*Source: `glotte.data/num_data.blood:63672`*

### `currency_suffix`

```blood
pub fn currency_suffix(i: u64) -> str { … }
```

*Source: `glotte.data/num_data.blood:63676`*

### `currency_symbol`

```blood
pub fn currency_symbol(locale_i: u64, code: str) -> Option<str> { … }
```

Look up `code` in the baked table for locale index `locale_i`.

*Source: `glotte.data/display_data.blood:364683`*

### `currency_symbol_for`

```blood
pub fn currency_symbol_for(i: u64, locale: u64) -> str { … }
```

*Source: `glotte.data/num_data.blood:63726`*

### `date_pattern`

```blood
pub fn date_pattern(locale_i: u64, style: u64) -> str { … }
```

Date pattern for style: 0 full, 1 long, 2 medium, 3 short.

*Source: `glotte.data/date_data.blood:307803`*

### `day_period`

```blood
pub fn day_period(locale_i: u64, key: u64, width: u64, standalone: bool) -> str { … }
```

Day period; key: 0 am, 1 pm, 2 noon, 3 midnight, 4 morning1, 5 morning2,
6 afternoon1, 7 afternoon2, 8 evening1, 9 night1, 10 night2.

*Source: `glotte.data/date_data.blood:307846`*

### `decimal_sep`

```blood
pub fn decimal_sep(i: u64) -> str { … }
```

*Source: `glotte.data/num_data.blood:63616`*

### `decomp_count`

```blood
pub fn decomp_count() -> u64 { … }
```

Number of canonical decomposition records.

*Source: `glotte.data/collate_data.blood:160`*

### `decomp_cp`

```blood
pub fn decomp_cp(i: u64) -> u32 { … }
```

*Source: `glotte.data/collate_data.blood:164`*

### `decomp_len`

```blood
pub fn decomp_len(i: u64) -> u64 { … }
```

*Source: `glotte.data/collate_data.blood:172`*

### `decomp_map`

```blood
pub fn decomp_map(cp: u32) -> u32 { … }
```

Direct decomposition record index + 1 for cp in 0x00C0..0x3000 (0 = none).

*Source: `glotte.data/collate_data.blood:181`*

### `decomp_off`

```blood
pub fn decomp_off(i: u64) -> u32 { … }
```

*Source: `glotte.data/collate_data.blood:168`*

### `decomp_pool`

```blood
pub fn decomp_pool(i: u64) -> u32 { … }
```

*Source: `glotte.data/collate_data.blood:176`*

### `digit`

```blood
pub fn digit(row: u64, d: u8) -> str { … }
```

*Source: `glotte.data/num_data.blood:63734`*

### `digits_index`

```blood
pub fn digits_index(i: u64) -> u64 { … }
```

*Source: `glotte.data/num_data.blood:63648`*

### `era`

```blood
pub fn era(locale_i: u64, era: u64, width: u64) -> str { … }
```

Era name; era: 0 BC, 1 AD; width: 0 abbreviated, 1 wide, 2 narrow.

*Source: `glotte.data/date_data.blood:307828`*

### `fast_category`

```blood
pub fn fast_category(code: u64, kind: u8, value: u64) -> u8 { … }
```

Integer fast path for specialised locales: category index, or 255 when not specialised.

*Source: `glotte.data/plural_data.blood:2271`*

### `gmt_format`

```blood
pub fn gmt_format(locale_i: u64) -> str { … }
```

GMT offset pattern with `{0}` placeholder, e.g. `GMT{0}`.

*Source: `glotte.data/date_data.blood:307916`*

### `gmt_zero_format`

```blood
pub fn gmt_zero_format(locale_i: u64) -> str { … }
```

Format used for a zero GMT offset, e.g. `GMT` or `UTC`.

*Source: `glotte.data/date_data.blood:307922`*

### `group_params`

```blood
pub fn group_params(i: u64) -> u64 { … }
```

*Source: `glotte.data/num_data.blood:63664`*

### `group_primary`

```blood
pub fn group_primary(i: u64) -> u64 { … }
```

*Source: `glotte.data/num_data.blood:63652`*

### `group_secondary`

```blood
pub fn group_secondary(i: u64) -> u64 { … }
```

*Source: `glotte.data/num_data.blood:63656`*

### `group_sep`

```blood
pub fn group_sep(i: u64) -> str { … }
```

*Source: `glotte.data/num_data.blood:63620`*

### `implicit_base`

```blood
pub fn implicit_base(i: u64) -> u32 { … }
```

*Source: `glotte.data/collate_data.blood:216`*

### `implicit_count`

```blood
pub fn implicit_count() -> u64 { … }
```

Number of @implicitweights ranges.

*Source: `glotte.data/collate_data.blood:204`*

### `implicit_end`

```blood
pub fn implicit_end(i: u64) -> u32 { … }
```

*Source: `glotte.data/collate_data.blood:212`*

### `implicit_low`

```blood
pub fn implicit_low(i: u64) -> u32 { … }
```

*Source: `glotte.data/collate_data.blood:220`*

### `implicit_start`

```blood
pub fn implicit_start(i: u64) -> u32 { … }
```

*Source: `glotte.data/collate_data.blood:208`*

### `infinity`

```blood
pub fn infinity(i: u64) -> str { … }
```

*Source: `glotte.data/num_data.blood:63632`*

### `interval_fallback`

```blood
pub fn interval_fallback(locale_i: u64) -> str { … }
```

Fallback pattern for date intervals, with `{0}` and `{1}` placeholders.

*Source: `glotte.data/date_data.blood:307894`*

### `interval_pattern`

```blood
pub fn interval_pattern(locale_i: u64, skeleton: str, field: str) -> str { … }
```

Interval pattern for a skeleton (e.g. `yMMMd`) and differing field (`y`, `M`, `d`),
or the empty string when unknown.

*Source: `glotte.data/date_data.blood:307901`*

### `language`

```blood
pub fn language(locale_i: u64, code: str) -> Option<str> { … }
```

Look up `code` in the baked table for locale index `locale_i`.

*Source: `glotte.data/display_data.blood:364579`*

### `language_alias`

```blood
pub fn language_alias(key: str) -> Option<str> { … }
```

*Source: `glotte.data/locale_data.blood:9257`*

### `likely`

```blood
pub fn likely(key: str) -> Option<str> { … }
```

*Source: `glotte.data/locale_data.blood:9273`*

### `locale_count`

```blood
pub fn locale_count() -> u64 { … }
```

Number of baked locales.

*Source: `glotte.data/date_data.blood:307786`*

### `locale_count`

```blood
pub fn locale_count() -> u64 { … }
```

Number of baked locales.

*Source: `glotte.data/display_data.blood:364554`*

### `locale_count`

```blood
pub fn locale_count() -> u64 { … }
```

Number of baked locales.

*Source: `glotte.data/list_data.blood:11362`*

### `locale_index`

```blood
pub fn locale_index(tag: str) -> u64 { … }
```

Index of a baked locale tag, or 999 when absent.

*Source: `glotte.data/display_data.blood:364567`*

### `locale_index`

```blood
pub fn locale_index(b0: u8, b1: u8, b2: u8) -> u64 { … }
```

*Source: `glotte.data/num_data.blood:382`*

### `locale_table`

```blood
pub fn locale_table(a: u8, b: u8) -> u32 { … }
```

Locale table index for a two-letter language code (0 = root).

*Source: `glotte.data/collate_data.blood:23`*

### `locale_tag`

```blood
pub fn locale_tag(i: u64) -> str { … }
```

Baked locale tag at index `i` (falls back to the first locale).

*Source: `glotte.data/date_data.blood:307791`*

### `locale_tag`

```blood
pub fn locale_tag(i: u64) -> str { … }
```

Baked locale tag at index `i` (falls back to the first locale).

*Source: `glotte.data/display_data.blood:364559`*

### `locale_tag`

```blood
pub fn locale_tag(i: u64) -> str { … }
```

Baked locale tag at index `i` (falls back to the first locale).

*Source: `glotte.data/list_data.blood:11367`*

### `mask`

```blood
pub fn mask(tag: [u8; 48], lang_len: u64, kind: u8) -> u32 { … }
```

Category mask for a locale language tag and plural kind (compatibility wrapper).

*Source: `glotte.data/plural_data.blood:5202`*

### `mask_code`

```blood
pub fn mask_code(code: u64, kind: u8) -> u32 { … }
```

Category mask for a three-byte language code and plural kind.

*Source: `glotte.data/plural_data.blood:1147`*

### `metazone_count`

```blood
pub fn metazone_count() -> u64 { … }
```

Number of baked metazones.

*Source: `glotte.data/date_data.blood:307983`*

### `metazone_name`

```blood
pub fn metazone_name(mz_i: u64, locale_i: u64, slot: u64) -> str { … }
```

Metazone display name; slot: 0 long standard, 1 long generic, 2 long daylight,
3 short standard, 4 short generic, 5 short daylight. Empty when unknown.

*Source: `glotte.data/date_data.blood:307989`*

### `min_grouping_digits`

```blood
pub fn min_grouping_digits(i: u64) -> u64 { … }
```

*Source: `glotte.data/num_data.blood:63660`*

### `minus_sign`

```blood
pub fn minus_sign(i: u64) -> str { … }
```

*Source: `glotte.data/num_data.blood:63624`*

### `month`

```blood
pub fn month(locale_i: u64, month_1_12: u64, width: u64, standalone: bool) -> str { … }
```

Month name; width: 0 wide, 1 abbreviated, 2 narrow.

*Source: `glotte.data/date_data.blood:307810`*

### `nan_str`

```blood
pub fn nan_str(i: u64) -> str { … }
```

*Source: `glotte.data/num_data.blood:63636`*

### `native_digit`

```blood
pub fn native_digit(d: u8) -> str { … }
```

*Source: `glotte.data/num_data.blood:63739`*

### `nfc_ccc`

```blood
pub fn nfc_ccc(cp: u32) -> u8 { … }
```

Canonical combining class of a code point (0 when not reordered).

*Source: `glotte.data/msg_data.blood:509`*

### `nfc_compose`

```blood
pub fn nfc_compose(a: u32, b: u32) -> Option<u32> { … }
```

Canonical composition of two code points, if one exists.

*Source: `glotte.data/msg_data.blood:487`*

### `nfc_decomp`

```blood
pub fn nfc_decomp(cp: u32) -> Option<(u32, u32)> { … }
```

Canonical decomposition of a code point as (first, second); second is 0 when absent.

*Source: `glotte.data/msg_data.blood:465`*

### `offset_has_minutes`

```blood
pub fn offset_has_minutes(locale_i: u64) -> bool { … }
```

Whether the locale's offset pattern includes minutes.

*Source: `glotte.data/date_data.blood:307946`*

### `offset_negative_sign`

```blood
pub fn offset_negative_sign(locale_i: u64) -> str { … }
```

Sign written for negative offsets.

*Source: `glotte.data/date_data.blood:307934`*

### `offset_positive_sign`

```blood
pub fn offset_positive_sign(locale_i: u64) -> str { … }
```

Sign written for positive offsets.

*Source: `glotte.data/date_data.blood:307928`*

### `offset_separator`

```blood
pub fn offset_separator(locale_i: u64) -> str { … }
```

Separator between offset hours and minutes.

*Source: `glotte.data/date_data.blood:307940`*

### `parent`

```blood
pub fn parent(key: str) -> Option<str> { … }
```

*Source: `glotte.data/locale_data.blood:9277`*

### `pattern`

```blood
pub fn pattern(locale_i: u64, kind: u64, length: u64, slot: u64) -> str { … }
```

CLDR list pattern for (locale, kind, length, slot); slot: 0 start, 1 middle, 2 end, 3 two.

*Source: `glotte.data/list_data.blood:11375`*

### `percent_prefix`

```blood
pub fn percent_prefix(i: u64) -> str { … }
```

*Source: `glotte.data/num_data.blood:63640`*

### `percent_suffix`

```blood
pub fn percent_suffix(i: u64) -> str { … }
```

*Source: `glotte.data/num_data.blood:63644`*

### `plus_sign`

```blood
pub fn plus_sign(i: u64) -> str { … }
```

*Source: `glotte.data/num_data.blood:63628`*

### `program`

```blood
pub fn program(tag: [u8; 48], lang_len: u64, kind: u8) -> (u64, u64) { … }
```

Packed bytecode for a locale language tag and plural kind (compatibility wrapper).

*Source: `glotte.data/plural_data.blood:5187`*

### `program_byte`

```blood
pub fn program_byte(i: u64) -> u8 { … }
```

Read one byte from the packed bytecode pool.

*Source: `glotte.data/plural_data.blood:12`*

### `program_range`

```blood
pub fn program_range(code: u64, kind: u8) -> (u64, u64) { … }
```

Byte range of the packed bytecode for a three-byte language code (2-letter codes have a zero third byte) and plural kind.

*Source: `glotte.data/plural_data.blood:23`*

### `quarter`

```blood
pub fn quarter(locale_i: u64, quarter_1_4: u64, width: u64, standalone: bool) -> str { … }
```

Quarter name; quarter: 1..4; width: 0 abbreviated, 1 wide, 2 narrow.

*Source: `glotte.data/date_data.blood:307836`*

### `region_name`

```blood
pub fn region_name(locale_i: u64, code: str) -> Option<str> { … }
```

Look up `code` in the baked table for locale index `locale_i`.

*Source: `glotte.data/display_data.blood:364605`*

### `relative_pattern`

```blood
pub fn relative_pattern(locale_i: u64, unit: u64, future: bool, category: u64) -> str { … }
```

Relative pattern for a unit (0 second .. 6 year), direction, and plural category
(0 zero, 1 one, 2 two, 3 few, 4 many, 5 other).

*Source: `glotte.data/date_data.blood:307871`*

### `relative_zero`

```blood
pub fn relative_zero(locale_i: u64, unit: u64) -> str { … }
```

Relative word for delta zero (e.g. `today`, `now`), or the empty string.

*Source: `glotte.data/date_data.blood:307880`*

### `schema_version`

```blood
pub fn schema_version() -> u64 { … }
```

Schema version of the generated collation data.

*Source: `glotte.data/collate_data.blood:28`*

### `schema_version`

```blood
pub fn schema_version() -> u64 { … }
```

Schema version of these tables.

*Source: `glotte.data/date_data.blood:307781`*

### `schema_version`

```blood
pub fn schema_version() -> u64 { … }
```

Schema version of these tables.

*Source: `glotte.data/display_data.blood:364549`*

### `schema_version`

```blood
pub fn schema_version() -> u64 { … }
```

Schema version of these tables.

*Source: `glotte.data/list_data.blood:11357`*

### `schema_version`

```blood
pub fn schema_version() -> u64 { … }
```

*Source: `glotte.data/locale_data.blood:9281`*

### `schema_version`

```blood
pub fn schema_version() -> u64 { … }
```

Schema version for the generated message tables.

*Source: `glotte.data/msg_data.blood:4`*

### `schema_version`

```blood
pub fn schema_version() -> u64 { … }
```

*Source: `glotte.data/num_data.blood:1817678`*

### `script`

```blood
pub fn script(locale_i: u64, code: str) -> Option<str> { … }
```

Look up `code` in the baked table for locale index `locale_i`.

*Source: `glotte.data/display_data.blood:364631`*

### `script_alias`

```blood
pub fn script_alias(key: str) -> Option<str> { … }
```

*Source: `glotte.data/locale_data.blood:9261`*

### `skeleton_pattern`

```blood
pub fn skeleton_pattern(locale_i: u64, skeleton: str) -> str { … }
```

Pattern for a skeleton (e.g. `yMMMd`), or the empty string when unknown.

*Source: `glotte.data/date_data.blood:307855`*

### `system_row`

```blood
pub fn system_row(locale: u64, native: bool) -> u64 { … }
```

*Source: `glotte.data/num_data.blood:405`*

### `tailor_base`

```blood
pub fn tailor_base(t: u32) -> u64 { … }
```

*Source: `glotte.data/collate_data.blood:241`*

### `tailor_count`

```blood
pub fn tailor_count(t: u32) -> u64 { … }
```

Number of tailoring overrides for table t.

*Source: `glotte.data/collate_data.blood:225`*

### `tailor_key1`

```blood
pub fn tailor_key1(i: u64) -> u32 { … }
```

*Source: `glotte.data/collate_data.blood:257`*

### `tailor_key2`

```blood
pub fn tailor_key2(i: u64) -> u32 { … }
```

*Source: `glotte.data/collate_data.blood:261`*

### `tailor_len`

```blood
pub fn tailor_len(i: u64) -> u32 { … }
```

*Source: `glotte.data/collate_data.blood:269`*

### `tailor_off`

```blood
pub fn tailor_off(i: u64) -> u32 { … }
```

*Source: `glotte.data/collate_data.blood:265`*

### `territory_alias`

```blood
pub fn territory_alias(key: str) -> Option<str> { … }
```

*Source: `glotte.data/locale_data.blood:9265`*

### `time_pattern`

```blood
pub fn time_pattern(locale_i: u64, style: u64) -> str { … }
```

Time pattern for style: 0 full, 1 long, 2 medium, 3 short.

*Source: `glotte.data/date_data.blood:307887`*

### `unified_count`

```blood
pub fn unified_count() -> u64 { … }
```

Number of Unified_Ideograph ranges.

*Source: `glotte.data/collate_data.blood:191`*

### `unified_end`

```blood
pub fn unified_end(i: u64) -> u32 { … }
```

*Source: `glotte.data/collate_data.blood:199`*

### `unified_start`

```blood
pub fn unified_start(i: u64) -> u32 { … }
```

*Source: `glotte.data/collate_data.blood:195`*

### `unit_lookup`

```blood
pub fn unit_lookup(id: str) -> u64 { … }
```

Unit index+1 for a unit identifier like "length-kilometer", or 0 when unknown.

*Source: `glotte.data/num_data.blood:1816921`*

### `unit_pattern`

```blood
pub fn unit_pattern(code: u64, locale: u64, long: bool, cat: u64) -> UnitPattern { … }
```

*Source: `glotte.data/num_data.blood:1817667`*

### `variant_alias`

```blood
pub fn variant_alias(key: str) -> Option<str> { … }
```

*Source: `glotte.data/locale_data.blood:9269`*

### `weekday`

```blood
pub fn weekday(locale_i: u64, weekday: u64, width: u64, standalone: bool) -> str { … }
```

Weekday name; weekday: 0 Monday .. 6 Sunday; width: 0 wide, 1 abbreviated, 2 narrow.

*Source: `glotte.data/date_data.blood:307819`*

### `zone_count`

```blood
pub fn zone_count() -> u64 { … }
```

Number of baked time-zone ids.

*Source: `glotte.data/date_data.blood:307952`*

### `zone_index`

```blood
pub fn zone_index(zone_id: str) -> u64 { … }
```

Index of a canonical IANA zone id, or `std.u64.MAX` when unknown.

*Source: `glotte.data/date_data.blood:307957`*

### `zone_metazone`

```blood
pub fn zone_metazone(zone_i: u64) -> u64 { … }
```

Metazone index for a baked zone index, or `std.u64.MAX` when the zone
has no metazone.

*Source: `glotte.data/date_data.blood:307975`*

### `zone_override_name`

```blood
pub fn zone_override_name(zone_i: u64, locale_i: u64, slot: u64) -> str { … }
```

Explicit zone display name overriding the metazone name; slot layout as
`metazone_name`. Empty when the zone has no explicit name.

*Source: `glotte.data/date_data.blood:308039`*
