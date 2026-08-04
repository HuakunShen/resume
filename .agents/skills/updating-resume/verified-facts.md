# Verified facts

Confirmed as of 2026-08-04. Sources are given so a claim can be re-checked rather than re-discovered.

**This file is incomplete, and that is expected.** It covers roughly half of master's bullets — the ones surveyed so far. Material with no entry here (the Go market service and its ring-buffer/object-storage tiering, the write-ahead order rule and watermark backfill, the four-language config loaders, protobuf drift checking, Kunkun credential brokering) still traces to real code, but the citation was not recorded. If you use one of those bullets, re-survey and **append the citation here**. A claim you cannot cite is a claim you cannot defend in an interview.

**Append as you work.** Every survey that produces a used claim adds a row. This file only stays useful if it grows.

**Staleness.** Download and star counts: re-check if older than ~3 months. Repo visibility: re-check every time, it is one command. Code citations: line numbers drift; treat a miss as "find it again," not "the fact is wrong."

## Employment context (from Huakun — not in any repo)

- **Bitlake** is a friend's startup, a handful of people. He is the **only engineer on the platform**: backend microservices, operator frontend, cloud, execution — all his. Others focus on strategy research, and he also researches himself. He holds ~5% equity. The company has not been commercially successful.
  - Resume framing: "sole platform engineer" explains the breadth, which otherwise reads as inflation. Collaboration is expressed as *working with* the strategy researchers to take their models live — never as managing them. He has no reports; do not write any.
  - Equity percentage never goes on the resume. It is interview material.
  - Timeline gap worth knowing: the role starts Jan 2024, but the earliest Polymarket repo is 2025-08. The resume is not wrong; he needs an answer for what 2024 held.
- **Intel** was a **12-month PEY internship** (May 2020 – Apr 2021), team "Design and Analysis". Title must read Intern. Work: compiling a benchmark suite of FPGA designs against nightly Quartus builds, root-causing regressions with compiler engineers, building the automation, and parsing a competing vendor's toolchain logs for cross-vendor comparison.
- **Inossem** was **part-time**, overlapping his final undergrad year. Main work: leading the frontend of a warehouse-management system in Vue 3 against a Spring Boot backend owned by another team. He also did a PM stint on a small project and Shopify storefront work — **he dislikes this experience and does not want to discuss it**. It is kept in master only and removed from all variants; removing it creates no gap, because the dates sit inside his B.Sc.

## Numbers with sources

### PolyQuant / Bitlake

| Fact | Source |
|---|---|
| 140,518 events / 140,518 markets indexed | `polyquant/docs/DATA_GUIDE.md:111-125` |
| ~76 GB per-event order-book parquet + ~49 GB Binance options (resume says "125 GB") | `polyquant/docs/DATA_GUIDE.md:490` |
| Order-book reconstruction over 99.8% best bid/ask match; batching updates that share a server timestamp raised it from ~99.7% to 99.97% | `polyquant/research/orderbook-reconstructor/README.md:18-27,45-53` |
| Settlement oracle validated on 26,952 resolved events at 99.92% | `polyquant-v2/docs/PRICE_DATA_QUALITY_REPORT.md:305-341` |
| Two price sources cross-checked over 16.7M rows at r=0.9999 | same file, `:5-10,147-166` |
| Legacy archive captured only ~44% of expected events, thinning to one snapshot in the final 5s; proven an artifact by downsampling current data to the old profile | `polyquant/docs/HISTORICAL_DATA_NOTES.md:50-56,63-73,80-104` |
| Fill-model bug overstated fill rates by 15–35 points; dependent results retracted | `polyquant/research/microstructure-v3/OPTIMIZATION_REPORT.md:65-95` |
| Cross-engine parity: byte-for-byte agreement across 194 events, which surfaced a silent order-type defect | `polyquant-v2/research/flip/RESULTS.md:15-22` |
| Cost stress 7→30 bps/side; latency sweeps 0→2000 ms | `quant/docs/experiments/…`; `polyquant/research/flip/RESULTS.md:617-660` |
| Backtest/paper/live share one strategy code path; strategies consume a forward-only stream ordered on observation time | `polyquant-v2/docs/HARNESS_DESIGN.md:37-50`; `packages/harness/src/polyquant_harness/runtime.py:120,138` |
| Region latency: 36.8 ms vs 207.1 ms p50, traced to the edge-to-origin hop (resume says "5x") | `polyquant-v2/docs/INFRA_LATENCY.md:56-67` |
| Binance history 70 GB / 66,709 files, six dataset families, 11 symbols | measured on `ufo` via `du`/`find` |

**Unbacked — do not use:** the "33 µs per lookup" figure appears only in a planning doc with no checked-in benchmark output. The benchmark harness exists (`benchmark_reconstructor.py`) but was never run to a committed artifact.

### CrossCopy

| Fact | Source |
|---|---|
| Input recovery from a peer's death: 0.99 s (read side) vs >10 s (QUIC write idle timeout) | `.journal/2026-08-01-1930.md:178-181` (branch `feat/crossflow`) |
| Trust classifies relationships and selects consent policy; it does not authorize. Authorization is a separate peer-verifiable grant redeemed at a single channel-open point | `design/design.md:56-70,120-129` |
| Transport candidates ranked by provenance: VerifiedSession > LAN > CoordinationSnapshot > DNS/pkarr > Ticket > Relay; bounded to 4 candidates / 5 attempts | `packages/crosscopy-fabric/src/known_peer/address.rs:17-44`; `dial_strategy.rs:8-32` |
| Trust is evaluated before reachability — a revoked peer yields no dial plan at all | `dial_strategy.rs:76-82` |
| Dead-man release 1,500 ms; escape chord 3× Esc within 1,200 ms | `platform-bridge/src/model.rs:34`; `platform-head/src/session.rs:27-28` |
| Seven-tier conformance ladder; rule that a new tier must be shown to fail before it is trusted to pass; a tier was downgraded network→service for honesty | `tooling/feature-conformance/schema.ts:72-96`; `conformance/features/crossflow/feature.toml` |
| LocalSend interop verified against official clients on iPad/iPhone/Ubuntu and Huawei tablets, including wrong-fingerprint rejection | `docs/testing/localsend-v2.1-interop.md:1-40` |
| Native front ends: Swift (macOS/iOS), C#/WinUI, Kotlin/Compose, ArkTS (HarmonyOS, Rust cross-compiled to OpenHarmony via hand-written NAPI/C-ABI shim) | `apps/*`; `apps/harmony/README.md:1-30` |

**Do not claim:** NAT traversal (inherited from Iroh, not implemented, and never measured); any throughput number (the `37 MB/s` in the docs is a USB drive's write speed and `8.4 MB/s` is a UI format-string example); `apps/desktop` as production (its own docs call it a POC); folder sync and the hosted Quick Share domains (design only).

### Kunkun / kkrpc

| Fact | Source |
|---|---|
| 146 host API methods in a typed policy registry, fail-closed on anything unregistered, capability keys typed so no call site can invent one | `packages/plugin-runtime/src/host-api-policy.ts:29,236-246,272-290` |
| Runtime eligible only if it can enforce every declared capability at least as narrowly as declared | `.design/architecture/permissions.md:129-150`; `packages/core/src/process/backend-spawn.ts:259-301` |
| Filesystem/network sandbox scope derived from the plugin's own permissions rather than separate knobs | `.design/architecture/permissions.md:113-117` |
| Two-step symlink-safe fs authorization, resolving the nearest existing ancestor for writes | `apps/desktop/electron/shared/fs-permission-target.ts:29-48` |
| Composed cross-plugin permissions: caller contributes resource access, provider contributes tool access, anything else requires both | `packages/plugin-runtime/src/permissions.ts:464-500` |
| Per-window exact IPC channel allowlist; backend relay channels admitted only after a one-time token | `apps/desktop/electron/preload-plugin.ts:20-37` |
| Custom ESLint rule enforcing shell-agnostic core by resolving filesystem paths, not import text | `eslint-rules/enforce-runtime-layering.mjs:1-40` |
| kkrpc: 15 transports, per-call timeout + AbortSignal, structured errors, callback release, streaming over a windowed pull-credit protocol treating peer credit as untrusted; interop clients in Python/Go/Rust/Swift; CI runs real Redis/RabbitMQ/Kafka/NATS | `kkrpc/README.md:383-399`; `src/core/{channel,streaming-channel,protocol}.ts`; `.github/workflows/ci.yml:27-42` |
| W3C trace context implemented from scratch, propagated through RPC message metadata with no change to public signatures, 13 channels wrapped; hand-written 426-line OTLP/HTTP exporter | `packages/observability/src/{trace-context,kkrpc,otlp}.ts` |
| Agent has no privileged path — calls tools through the same broker and grants as any plugin | `.design/features/ai/agent-system.md:5` |
| Skills use progressive disclosure: bounded metadata, then `skill__load`, then `skill__read_resource`, containment-checked and size-capped | `packages/agent/src/skills/registry.ts:1-13` |

**Do not claim:** Tauri as Kunkun's desktop shell — `apps/desktop-tauri` is a ~20-line unmodified scaffold untouched since 2026-02-14; the desktop app is Electron. Nor `apps/light-shell` or the Glaze compatibility layer (both untracked WIP). Nor a general inbound MCP server (only two narrow built-in profiles; the general version is `Status: Proposed`). Nor "all extensions run sandboxed" — Raycast-compatibility plugins run with `bypassPermissions: true` and no process sandbox flags, which his own P0 backlog documents.

## External adoption

Re-check before use.

| Package | Last measured |
|---|---|
| `tauri-plugin-clipboard` | 121K crates.io downloads, 54K npm/year |
| `kunkunsh/kunkun` | 1,297 stars |
| `kkrpc` | 173 stars (below the 1K bar — name it, no number) |

## Skills-section justifications

Claims that were challenged and resolved, so they are not re-litigated:

- **gRPC** — real, via CrossCopy's local-control plane (ADR-027) and the CrossFlow platform bridge. Not present first-party in the quant repos.
- **Pulumi** — Huakun confirms it was used at Bitlake. No code in `~/Dev`; the only trace is a blog post in his knowledge base. Keep, on his word.
- **Terraform** — real but thin: one EKS setup in a `kunkun-services` worktree.
- **OpenTelemetry / Grafana** — strong, via Kunkun's hand-written OTLP exporter and from-scratch trace context. Do not cite PolyQuant for it: that repo has the LGTM compose stack but no first-party instrumentation.
