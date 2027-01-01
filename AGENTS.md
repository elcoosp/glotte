# AGENTS.md — glotte

## Ground rules

- Language: **English only** in code, comments, docs, tests.
- Toolchain: Blood `0.0.30`. Put it on PATH in every shell: `export PATH="$HOME/.blood/bin:$PATH"`.
- Read `docs/architecture.md` and the relevant `docs/milestones/m*.md` task list before editing.
- Blood skill reference: `~/.blood/toolchains/v0.0.25/share/skill/SKILL.md`,
  `references/language.md`, `references/errors.md`, `references/traps.md`.
- No global mutable state, no `needs` in the pure `glotte` package (`caps: []`, rendering functions
  declare no `needs`). Only `glotte.gen` / `glotte.cli` touch `std.sys.Fs` at the edge with
  `provide { std.sys.Host }`.
- No runtime parsing of CLDR/JSON/message source: data is baked into `glotte.data` by `glotte.gen`.
- No regex anywhere in `glotte` or tooling: token/JSON-based reading only.
- No `f64` in the numeric core: use `decimal.Decimal` plus digit-level arithmetic.

## File ownership (so parallel work never collides)

| Area | Runtime files | Generator | Generated data |
|---|---|---|---|
| locale | `glotte/locale*.blood` | `glotte.gen/locale_gen.blood` | `glotte.data/locale_data.blood` |
| plural | `glotte/plural*.blood` | `glotte.gen/plural_gen.blood` | `glotte.data/plural_data.blood` |
| num | `glotte/num*.blood` | `glotte.gen/num_gen.blood` | `glotte.data/num_data.blood` |
| date | `glotte/date*.blood` | `glotte.gen/date_gen.blood` | `glotte.data/date_data.blood` |
| list | `glotte/list*.blood` | `glotte.gen/list_gen.blood` | `glotte.data/list_data.blood` |
| msg | `glotte/msg*.blood` or `glotte/msg/*` | `glotte.gen/msg_gen.blood` | `glotte.data/msg_data.blood` |
| collate | `glotte/collate*.blood` or `glotte/collate/*` | `glotte.gen/collate_gen.blood` | `glotte.data/collate_data.blood` |
| cli | `glotte.cli/*` | — | — |

Shared infrastructure is owned by the coordinator: `workspace.blood`, `package.blood`,
`glotte.gen/main.blood`, `glotte.gen/context.blood`, `glotte/locale.blood`, `docs/`.

Do not edit another area's files. If a shared file or another area's API blocks you, write the
workaround in your own file and state the blocker in your final report.

## Data contract

- Generated data files live in `glotte.data/`, namespace `glotte.data.<domain>`, pure `pub`/`priv const`
  tables plus `pub fn` accessors. No parsing at runtime, no allocation in accessors.
- `glotte.gen` is one program with per-domain generators. `glotte.gen/main.blood` dispatches:
  `blood run glotte.gen.main -- --domain <name> --locales en,fr,ar,ja,ru --cldr data/cldr --out glotte.data`.
- CLDR JSON is vendored under `data/cldr/` (Unicode License V3). Never fetch at runtime.
- Locales in scope (186): `en`, `fr`, `ar`, `ja`, `ru`, `de`, `es`, `it`, `pt`, `zh`, `ko`,
  `hi`, `pl`, `tr`, `id`, `nl`, `sv`, `da`, `fi`, `nb`, `is`, `uk`, `cs`, `sk`, `hu`, `ro`, `bg`,
  `el`, `hr`, `sr`, `sl`, `lt`, `lv`, `et`, `he`, `fa`, `ur`, `vi`, `th`, `ms`, `fil`, `bn`, `ta`,
  `ca`, `cy`, `af`, `sq`, `kk`, `hy`, `sw`, `be`, `bs`, `mk`, `ka`, `az`, `uz`, `ky`, `tg`, `mn`,
  `my`, `km`, `lo`, `si`, `ne`, `mr`, `gu`, `pa`, `te`, `kn`, `ml`, `or`, `as`, `zu`, `xh`, `ha`,
  `yo`, `ig`, `am`, `so`, `rw`, `lb`, `fo`, `ga`, `gd`, `br`, `eu`, `gl`, `oc`, `rm`, `ckb`,
  `ps`, `sd`, `tt`, `ug`, `jv`, `su`, `ceb`, `mi`, `yi`, `ba`, `ak`, `ast`, `bgc`, `bgn`,
  `bho`, `blo`, `bo`, `brx`, `bss`, `bua`, `ccp`, `ce`, `cho`, `chr`, `csw`, `cv`, `doi`, `dsb`,
  `dz`, `ee`, `eo`, `fur`, `fy`, `gaa`, `gsw`, `hsb`, `ht`, `ia`, `ie`, `ii`, `jgo`, `kaa`,
  `kea`, `kgp`, `kok`, `ks`, `ksh`, `ku`, `kxv`, `lij`, `lld`, `lmo`, `lrc`, `mai`, `mgo`, `mni`,
  `mt`, `mzn`, `nds`, `nn`, `no`, `nqo`, `nso`, `om`, `os`, `pcm`, `pis`, `pms`, `prg`, `qu`,
  `raj`, `sa`, `sah`, `sat`, `sc`, `scn`, `se`, `shn`, `st`, `syr`, `szl`, `ti`, `tk`, `tn`, `to`,
  `tok`, `tpi`, `tyv`, `vec`, `vmw`, `wae`, `wo`, `xnr`, `yrl`, `yue`, `za`.

## Verification

- Run targeted checks while iterating: `blood check glotte/<file>.blood && blood test glotte/<file>.blood`.
- Use an isolated store DB if concurrent agents share the machine:
  `blood --db /tmp/glotte-db-<area> ...`.
- Finish gate for the workspace: `blood check && blood lint && blood test`.
- Tests live next to code as `<name>_tests.blood`. Vendored corpora live in `fixtures/`.
- A change is done only when the relevant tests pass and no unrelated checks regress.
