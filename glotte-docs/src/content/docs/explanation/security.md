---
title: "Security"
description: "Reporting a vulnerability Please report security issues privately through GitHub's private vulnerability reporting rather than opening a public issue."
type: explanation
sidebar:
  order: 3
---
## Reporting a vulnerability

Please report security issues privately through GitHub's
[private vulnerability reporting](https://github.com/elcoosp/glotte/security/advisories/new)
rather than opening a public issue. Include the affected version, a minimal
reproduction and the impact you expect.

You can expect an acknowledgement within a few days. This project is maintained
on a best-effort basis and does not offer a bug bounty.

## Scope

glotte is a pure Blood library with no runtime input parsing and no network or
filesystem access in the `glotte` package. Issues in the generator (`glotte.gen`)
or in the vendored CLDR and Unicode data are also in scope.
