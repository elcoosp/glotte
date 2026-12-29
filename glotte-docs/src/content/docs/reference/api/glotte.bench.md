---
title: "glotte.bench"
description: "Public API of glotte.bench."
type: reference
sidebar:
  order: 101
---
Public API of the `glotte.bench` package.

Source: [`glotte.bench/`](https://github.com/elcoosp/glotte/tree/main/glotte.bench)

## Functions

### `bench_collate_compare`

```blood
pub fn bench_collate_compare(mut b: std.perf.Bencher) -> u64 { … }
```

*Source: `glotte.bench/bench_collate.blood:3`*

### `bench_collate_sort_key`

```blood
pub fn bench_collate_sort_key(mut b: std.perf.Bencher) -> u64 { … }
```

*Source: `glotte.bench/bench_collate.blood:25`*

### `bench_date_datetime_format`

```blood
pub fn bench_date_datetime_format(mut b: std.perf.Bencher) -> u64 { … }
```

*Source: `glotte.bench/bench_date.blood:31`*

### `bench_date_format`

```blood
pub fn bench_date_format(mut b: std.perf.Bencher) -> u64 { … }
```

*Source: `glotte.bench/bench_date.blood:3`*

### `bench_date_zone_format`

```blood
pub fn bench_date_zone_format(mut b: std.perf.Bencher) -> u64 { … }
```

*Source: `glotte.bench/bench_date.blood:16`*

### `bench_list_format`

```blood
pub fn bench_list_format(mut b: std.perf.Bencher) -> u64 { … }
```

*Source: `glotte.bench/bench_list.blood:3`*

### `bench_locale_canonicalize`

```blood
pub fn bench_locale_canonicalize(mut b: std.perf.Bencher) -> u64 { … }
```

*Source: `glotte.bench/bench_locale.blood:22`*

### `bench_locale_canonicalize_base`

```blood
pub fn bench_locale_canonicalize_base(mut b: std.perf.Bencher) -> u64 { … }
```

*Source: `glotte.bench/bench_locale.blood:32`*

### `bench_locale_chain`

```blood
pub fn bench_locale_chain(mut b: std.perf.Bencher) -> u64 { … }
```

*Source: `glotte.bench/bench_locale.blood:42`*

### `bench_locale_match_accept`

```blood
pub fn bench_locale_match_accept(mut b: std.perf.Bencher) -> u64 { … }
```

*Source: `glotte.bench/bench_locale.blood:12`*

### `bench_locale_negotiate_filter`

```blood
pub fn bench_locale_negotiate_filter(mut b: std.perf.Bencher) -> u64 { … }
```

*Source: `glotte.bench/bench_locale.blood:64`*

### `bench_locale_negotiate_lookup`

```blood
pub fn bench_locale_negotiate_lookup(mut b: std.perf.Bencher) -> u64 { … }
```

*Source: `glotte.bench/bench_locale.blood:52`*

### `bench_locale_negotiate_lookup_wide`

```blood
pub fn bench_locale_negotiate_lookup_wide(mut b: std.perf.Bencher) -> u64 { … }
```

*Source: `glotte.bench/bench_locale.blood:101`*

### `bench_locale_parse`

```blood
pub fn bench_locale_parse(mut b: std.perf.Bencher) -> u64 { … }
```

*Source: `glotte.bench/bench_locale.blood:3`*

### `bench_locale_parse_posix`

```blood
pub fn bench_locale_parse_posix(mut b: std.perf.Bencher) -> u64 { … }
```

*Source: `glotte.bench/bench_locale.blood:91`*

### `bench_locale_text_direction`

```blood
pub fn bench_locale_text_direction(mut b: std.perf.Bencher) -> u64 { … }
```

*Source: `glotte.bench/bench_locale.blood:74`*

### `bench_msg_render_html`

```blood
pub fn bench_msg_render_html(mut b: std.perf.Bencher) -> u64 { … }
```

*Source: `glotte.bench/bench_msg.blood:53`*

### `bench_msg_render_parts`

```blood
pub fn bench_msg_render_parts(mut b: std.perf.Bencher) -> u64 { … }
```

*Source: `glotte.bench/bench_msg.blood:70`*

### `bench_msg_render_plural`

```blood
pub fn bench_msg_render_plural(mut b: std.perf.Bencher) -> u64 { … }
```

*Source: `glotte.bench/bench_msg.blood:19`*

### `bench_msg_render_select`

```blood
pub fn bench_msg_render_select(mut b: std.perf.Bencher) -> u64 { … }
```

*Source: `glotte.bench/bench_msg.blood:36`*

### `bench_msg_render_simple`

```blood
pub fn bench_msg_render_simple(mut b: std.perf.Bencher) -> u64 { … }
```

*Source: `glotte.bench/bench_msg.blood:3`*

### `bench_num_bytes`

```blood
pub fn bench_num_bytes(mut b: std.perf.Bencher) -> u64 { … }
```

*Source: `glotte.bench/bench_num.blood:42`*

### `bench_num_currency_minor`

```blood
pub fn bench_num_currency_minor(mut b: std.perf.Bencher) -> u64 { … }
```

*Source: `glotte.bench/bench_num.blood:30`*

### `bench_num_format_decimal`

```blood
pub fn bench_num_format_decimal(mut b: std.perf.Bencher) -> u64 { … }
```

*Source: `glotte.bench/bench_num.blood:16`*

### `bench_num_format_i64`

```blood
pub fn bench_num_format_i64(mut b: std.perf.Bencher) -> u64 { … }
```

*Source: `glotte.bench/bench_num.blood:3`*

### `bench_num_format_indian`

```blood
pub fn bench_num_format_indian(mut b: std.perf.Bencher) -> u64 { … }
```

*Source: `glotte.bench/bench_num.blood:54`*

### `bench_plural_ar_sl_lt`

```blood
pub fn bench_plural_ar_sl_lt(mut b: std.perf.Bencher) -> u64 { … }
```

*Source: `glotte.bench/bench_plural.blood:13`*

### `bench_plural_category`

```blood
pub fn bench_plural_category(mut b: std.perf.Bencher) -> u64 { … }
```

*Source: `glotte.bench/bench_plural.blood:3`*

### `bench_plural_pl_ru_fr`

```blood
pub fn bench_plural_pl_ru_fr(mut b: std.perf.Bencher) -> u64 { … }
```

*Source: `glotte.bench/bench_plural.blood:29`*

### `locale_of`

```blood
pub fn locale_of(tag: str) -> glotte.locale.Locale { … }
```

*Source: `glotte.bench/bench_util.blood:3`*
