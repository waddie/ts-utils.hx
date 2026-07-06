# ts-utils.hx

Shared tree-sitter helpers for Helix Steel plugins.

## Modules

- `ts.scm` – tree/rope glue. Document and tree access, byte↔char conversion,
  node geometry (as char offsets), node lookup by char offset, and re-exports of
  the `tsnode-*` builtins.
- `nav.scm` – structural navigation. Sibling lookup (`named-siblings`,
  `next-named-sibling`, `prev-named-sibling`) and the parent-climbing variants
  (`next-named-sibling/climb`, `prev-named-sibling/climb`) that match Helix’s
  built-in sibling motions.

## Use

Depend on it from a plugin's `cog.scm`:

```scheme
(define dependencies
  (list (hash '#:name "ts-utils.hx"
              '#:git-url "https://github.com/waddie/ts-utils.hx.git")))
```

Then require the modules by package path:

```scheme
(require "ts-utils.hx/ts.scm")
(require "ts-utils.hx/nav.scm")
```

## License

Copyright © 2026 Tom Waddington

Distributed under the MIT License. See LICENSE file for details.
