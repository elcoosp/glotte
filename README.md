# glotte

`glotte` is a CLDR/Unicode internationalization library for the Blood language.

- **Locale** negotiation (`glotte.locale`)
- **Numbers** (`glotte.num`) and **plural rules** (`glotte.plural`)
- **Dates** (`glotte.date`) and **lists** (`glotte.list`)
- **MessageFormat 2** (`glotte.msg`) compiled to baked write plans
- **Collation** (`glotte.collate`, UCA/Ducet)

All data is baked at build time by `glotte.gen` into `glotte.data`; the runtime
never parses CLDR, JSON, or message source. The core package is pure (`caps: []`,
`needs {}`), so it is identical native, VM, and wasm.

## Workspace layout

```
workspace.blood        workspace manifest (Blood toolchain 0.0.25)
glotte/                runtime library (pure)
glotte.data/           generated tables (baked by glotte.gen)
glotte.gen/            build-time CLDR -> glotte.data generator
glotte.cli/            check / extract / fmt / debug / pseudo tooling
fixtures/              vendored conformance corpora (Unicode License V3)
docs/                  architecture, roadmap, milestone task lists
```

## Toolchain

```sh
export PATH="$HOME/.blood/bin:$PATH"
blood check
blood test
```

## Docs

- [Architecture](docs/architecture.md)
- [Roadmap](docs/roadmap.md)
- Milestones: [M0](docs/milestones/m0.md) · [M1](docs/milestones/m1.md) · [M2](docs/milestones/m2.md) · [M3](docs/milestones/m3.md) · [M4](docs/milestones/m4.md)
