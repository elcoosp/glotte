---
title: "explanation/how-it-works"
description: "mermaid flowchart LR CLDR[CLDR JSON in data/cldr] -- GEN[glotte.gen] GEN -- DATA[glotte.data baked tables] DATA -- LIB[glotte pure runtime] LIB -- APP[your app] LIB -- CLI[glotte.c"
type: explanation
sidebar:
  order: 4
---
```mermaid
flowchart LR
  CLDR[CLDR JSON in data/cldr] --> GEN[glotte.gen]
  GEN --> DATA[glotte.data baked tables]
  DATA --> LIB[glotte pure runtime]
  LIB --> APP[your app]
  LIB --> CLI[glotte.cli]
```

`workspace.blood` is the manifest; `glotte/` is the runtime library, `glotte.data/` the generated tables, `glotte.gen/` the CLDR generator, `glotte.cli/` the aorte-based tooling, `glotte.bench/` the benchmarks, `fixtures/` the vendored conformance corpora (Unicode License V3).
