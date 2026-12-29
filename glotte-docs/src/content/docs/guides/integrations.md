---
title: "glotte — inter-library integration"
description: "Dogfooding runs alongside the main roadmap; it never blocks library work."
type: how-to
sidebar:
  order: 2
---
Dogfooding runs alongside the main roadmap; it never blocks library work.

## CLI on aorte (AORT-1)

`glotte.cli` subcommands (`check`, `extract`, `fmt`, `debug --locale`, `pseudo`) are built on
`aorte` for argument parsing, help and provenance. Config/provenance (CLDR version pinned,
catalogue paths) comes from aorte. Expected surface:

- `glotte check` — missing keys, malformed MF2, missing plural categories for the target locale,
  unused variables.
- `glotte extract` — scans `.blood`/`.bsx` sources via tokens (never regex).
- `glotte fmt` — canonical catalogue printer.
- `glotte debug --locale fr-FR --key …` — resolved locale, fallback chain, plural operands + rule,
  resolved pattern, pinned CLDR/Unicode version, locale bytes.

## bsx integration (BSX-1)

bsx message keys are verified at build time; rendering goes through glotte formatters
(numbers, dates, lists, plural categories). `t("key", args)` in views; categories checked per
target locale at build time.

## thrombin diagnostics (THRO-1)

`glotte.cli` diagnostics use thrombin's JSON-lines stream with stable diagnostic codes and source
positions. Adapter pinned at `github:elcoosp/thrombin@e6aa580` (`--path thrombin --name thrombin`).
Localized + pluralized tool messages go through `thrombin.Snapshot { message, help, notes, .. }`
and `thrombin.Snapshot.render(snap, Handler.Compact)`.

## clot (CLOT-1)

The natural clot touchpoint is the Blood Bank demo (formatted money amounts, front-end plurals,
localized sorting), not the ORM core.

## Constraints

- Pinned GitHub deps only (no local clones).
- `glotte` stays capability-free: no `.Clock`, no mutable global locale.
