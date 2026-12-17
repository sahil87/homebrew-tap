# homebrew-tap

> [!WARNING]
> **Deprecated — Frozen Migration Bridge.** `sahil87/homebrew-tap` is frozen at `shll 0.3.12` / `hexokit 3.44.0` as a migration bridge for existing Homebrew installs and no longer receives new releases. All new installs and updates use `curl -fsSL https://shll.ai/install | sh`.

> Part of [@sahil87's open source toolkit](https://hexokit.com) — see all projects there.

A Homebrew tap for the CLIs I build and use daily.

## Install

Head to [shll.ai](https://shll.ai) — one command bootstraps the whole toolkit:

```bash
curl -fsSL https://shll.ai/install | sh
```

This installs `shll` and runs `shll install`, which sets up everything below.

## Formulas

| Formula | Description |
|---------|-------------|
| [`fab-kit`](https://github.com/sahil87/fab-kit) | Specification-driven development toolkit |
| [`hexokit`](https://github.com/sahil87/run-kit) | Tmux session manager with web UI (installs `hexokit` + `rk`/`xk`/`run-kit` aliases) |
| [`tu`](https://github.com/sahil87/tu) | AI coding assistant cost tracking CLI |
| [`hop`](https://github.com/sahil87/hop) | Quick repo navigation and operations |
| [`wt`](https://github.com/sahil87/wt) | Git worktree management CLI |
| [`idea`](https://github.com/sahil87/idea) | Idea capture CLI |
| [`shll`](https://github.com/sahil87/shll) | Meta-CLI composing the sahil87 toolkit |

## License

[MIT](LICENSE). Issues and PRs welcome on the individual project repos linked above.
