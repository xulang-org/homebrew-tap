# homebrew-tap

Official Homebrew tap for [`xulang-org`](https://github.com/xulang-org) CLI tools (`xu`, `xum`, `fatext`).

## Formulas

### `xu` — Xu Programming Language Toolchain & Command Suite

```sh
brew install xulang-org/tap/xu
xu --version
xu version --all
```

- **Commands included**: `xu`, `xu-fmt`, `xu-doc`, `xu-map`, `xu-doctor`, `xu-lsp`, `xu-desktop`, `xu-phone`, `xu-native`, `xu-setup`, `xu-update`, `xu-xacp` (with bundled stdlib `src/`, `packages/`, and `xu_native.h`)
- **Upgrade**: `brew upgrade xulang-org/tap/xu` (recommended over `xu update` for Homebrew-managed installs)
- **Source**: [`xulang-org/xu`](https://github.com/xulang-org/xu)
- **Platforms**: macOS (`arm64` / `x64`), Linux (`arm64` / `x64`)
- **Verification**: Verified against release `SHA256SUMS` at [`xulang-org/xu/releases`](https://github.com/xulang-org/xu/releases)

### `xum` — GPU-First Multi-Core Media & AI Engine

```sh
brew install xulang-org/tap/xum
xum --version
xum doctor
```

- **Source**: [`xulang-org/xum`](https://github.com/xulang-org/xum)
- **Platforms**: macOS (`arm64` / `x64`), Linux (`arm64` / `x64`)
- **Verification**: Verified against release `SHA256SUMS` at [`xulang-org/xum/releases`](https://github.com/xulang-org/xum/releases)

### `fatext` — Single-Binary CLI Client for `fatext.com`

```sh
brew install xulang-org/tap/fatext
fatext --version
```

- **Source**: [`xulang-org/fatext-cli`](https://github.com/xulang-org/fatext-cli)
- **Verification**: Verified against release `SHA256SUMS` at [`https://fatext.com/dl/SHA256SUMS`](https://fatext.com/dl/SHA256SUMS)
