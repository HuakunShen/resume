# Project paths

**Confirm these before using them.** Paths move, branches advance, and some work exists only on a remote box. Ask rather than assume — especially for any project not listed here.

Everything under `~/Dev`.

## Bitlake (employment — quantitative trading startup)

Presented as one role, `Founding Engineer`, Jan 2024 – Present. All quant work is attributed here, including the Binance research, so the resume does not have to explain why he researches strategies on his own time but not at work.

| Path | What it is | Caveats |
|---|---|---|
| `polyquant` | v1 Polymarket monorepo | 7 research tracks. `docs/DATA_GUIDE.md` and `docs/HISTORICAL_DATA_NOTES.md` hold the data-scale and sampling-bias material. |
| `polyquant-v2` | Newer Polymarket monorepo, branch `v3` | The harness (`packages/harness`) and `docs/HARNESS_DESIGN.md` live here. Local checkout runs behind the `ufo` copy. |
| `quant` | Binance/CEX strategy research | **The local checkout is a 6-commit stub.** The real repo is on `ufo` — see below. |
| `polyinsight`, `polyinsight-v2` | Earlier Polymarket analytics platform | Oldest Polymarket work (from 2025-08). |
| `polymarket-kit`, `polymarket-quant`, `binance-data-loader` | Supporting libraries | |

## Flagship projects

| Path | What it is | Caveats |
|---|---|---|
| `CrossCopy` | Cross-platform device collaboration | Working tree is on `dev`. **`feat/crossflow` is ~141 commits ahead** and holds all CrossFlow hardware-verification material. Survey both. Repo is private. |
| `kunkun` | AI workflow and plugin platform, branch `v2` | Public as `kunkunsh/kunkun`. |
| `kkrpc` | The RPC library, published to npm and JSR | Public as `kunkunsh/kkrpc`. |

## Remote box

`ssh ufo` — key-based, no password. Work lives under `~/dev` (lowercase). Some projects have git worktrees attached.

`ufo:~/dev/quant` is the significant one: far larger than the local stub, with the Binance live-collection infrastructure and the experiment corpus. Survey it directly over ssh, read-only.

## Public repos worth citing

Verify current numbers before use — they change.

| Repo | Signal |
|---|---|
| `kunkunsh/kunkun` | Star count (was 1.3K+) |
| `CrossCopy/tauri-plugin-clipboard` | crates.io + npm downloads — the strongest external-adoption number |
| `kunkunsh/kkrpc` | Downloads; star count is below the 1K bar, so name the library without a number |
| `HuakunShen/devclean` | Minor |

Check with:

```bash
gh repo view <owner>/<repo> --json nameWithOwner,isPrivate,stargazerCount
curl -s "https://api.npmjs.org/downloads/point/last-year/<pkg>"
curl -s "https://crates.io/api/v1/crates/<crate>" -H "User-Agent: resume-check"
```

## Older roles

Detail for Intel, Inossem, and the UofT TA role was recovered from `resume-2025.tex` in this repo — check there before asking, but confirm anything that conflicts with the current text.
