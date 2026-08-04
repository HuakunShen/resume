#import "@preview/simple-technical-resume:0.1.1": *
#import "shared/common.typ": resume-style, education-full, language-skills, kunkun-positioning, crosscopy-positioning, project-title, kunkun-repo, crosscopy-repo

#show: resume-style

#custom-title("Summary")[
  Software engineer and systems architect building AI platforms, cross-device infrastructure, and real-time trading systems. Delivers end to end across product design, distributed services, native desktop software, quantitative research, and cloud operations.
]

#custom-title("Experience")[
  #work-heading(
    "Founding Engineer",
    "Bitlake (Quantitative Trading Startup)",
    "Shenzhen, China",
    datetime(year: 2024, month: 1, day: 1),
    "Present",
  )[
    - *Ownership.* Sole platform engineer at a small quantitative trading startup: owned the multi-exchange trading system end to end -- exchange integration, backend microservices, operator frontend, cloud infrastructure, and risk-gated execution.
    - *Platform.* Built *PolyQuant*, Bitlake's Binance and Polymarket platform, around a consistent market model shared by real-time ingestion, historical replay, research, and automated execution, indexing *140K+ prediction-market events* over *125 GB* of order-book and options history.
    - *Services.* Consolidated market-data collection, an embedded database, an HTTP/SSE market API, and archive loading into one Go service, serving recent history from a bounded in-memory ring buffer and falling back to object storage only on a miss.
    - *Market data.* Built an order-book reconstructor that replays incremental updates onto periodic snapshots and matches exchange-recorded best bid and ask *over 99.8%* of the time, after tracing the residual error to updates that share a server timestamp and must be applied as one atomic batch.
    - *Data quality.* Validated the settlement oracle against *26,952 resolved events* at *99.92%* agreement, and cross-checked two independent price sources across *16.7M rows* at a correlation of 0.9999, then published per-source clock-calibration offsets the rest of the system consumes.
    - *Data forensics.* Diagnosed a sampling bias in a legacy market-data archive that captured only *44% of expected events* and thinned to a single snapshot in the final five seconds, exactly where the signal lived; proved it was an artifact by downsampling current tick data to the old density profile and reproducing the old numbers, then wrote the reuse policy that followed.
    - *Backtest engine.* Wrote the event-driven engine the research runs on: backtest, paper, and live share one strategy code path with only the data source and broker swapped, and strategies consume a forward-only stream ordered on observation time, removing the usual class of look-ahead bugs by construction.
    - *Execution modeling.* Modeled fills explicitly rather than optimistically -- three maker fill models, per-fill fee and rebate schedules, and a configurable order-arrival latency -- then audited the models themselves, correcting a fill bug that had overstated fill rates by *15-35 points* and retracting the conclusions that depended on it.
    - *Verification.* Ported a strategy onto an independent third-party engine and required byte-for-byte agreement with the in-house backtest across *194 events*, which surfaced a silent order-type defect the single-implementation tests had missed.
    - *Research.* Ran research as a falsification pipeline across *dozens of strategy families* on Polymarket and Binance: pre-registered parameter grids, locked out-of-sample windows, cost stress from *7 to 30 bps per side*, latency sweeps from 0 to 2000 ms, and negative results published rather than buried.
    - *Research data.* Collected and maintained *70 GB across 66,709 files* spanning six Binance dataset families and 11 symbols, all derived from one-minute source data so every timeframe resamples from a single source of truth.
    - *Infrastructure.* Measured venue round-trip latency from candidate regions, found a *5x* gap that traced to the edge-to-origin hop rather than last-mile, and split collection and execution workloads across regions on that evidence.
    - *Execution reliability.* Worked with the strategy researchers to take selected models live behind idempotent order placement keyed on a client-generated id, a write-ahead rule that persists the order record before the venue call so no fill can arrive without a matching row, and watermark-based backfill that replays missed events on restart.
    - *Cross-language contracts.* Kept one configuration schema with loaders in Python, TypeScript, Go, and Rust, a shared domain model in three languages, and a single database schema from which the ORM is generated.
    - *AI.* Architected a news-to-trade workflow that indexes breaking news, retrieves candidate prediction markets through *RAG*, combines probability estimates from multiple *LLMs*, and turns model-price divergence into trade intents only after deterministic freshness, cost, and risk checks.
    - *Interfaces.* Exposed market evidence, research, and execution operations as typed *MCP* tools, alongside operator dashboards that kept humans in control of automated trading.
  ]

  #work-heading(
    "Teaching Assistant",
    "University of Toronto",
    "Toronto, ON",
    datetime(year: 2022, month: 9, day: 1),
    datetime(year: 2023, month: 4, day: 1),
  )[
    - Taught three courses -- *Software Design*, *Systems Programming*, and *Programming on the Web* -- covering software architecture and design, Java, C and Linux systems programming, and full-stack web development.
  ]

  #work-heading(
    "Frontend Developer (Part-time)",
    "Inossem Canada Inc.",
    "Toronto, ON",
    datetime(year: 2021, month: 12, day: 1),
    datetime(year: 2022, month: 7, day: 1),
  )[
    - Led frontend development of a warehouse-management system in *Vue 3*, owning the client-facing application end to end against a *Spring Boot* backend built by another team.
    - Translated client warehouse workflows into interface design and coordinated with backend engineers and designers through release.
  ]

  #work-heading(
    "Software Engineer Intern",
    "Intel Corporation",
    "Toronto, ON",
    datetime(year: 2020, month: 5, day: 1),
    datetime(year: 2021, month: 4, day: 1),
  )[
    - *Regression analysis.* On the Design & Analysis team, compiled a benchmark suite of representative FPGA designs against every nightly *Quartus* build, tracking generated-design Fmax, compile time, and peak memory so regressions surfaced the day the change landed.
    - *Root cause.* Isolated degradations to the responsible compiler changes and handed compiler engineers reproducible failing designs, then verified their fixes against the same suite.
    - *Tooling.* Built the internal developer tooling that made this continuous rather than manual -- automated compile sweeps, result collection, and pre/post-change comparison reporting across the design set.
    - *Competitive benchmarking.* Extended that tooling to parse a competing vendor's toolchain logs into a common schema, turning cross-vendor quality-of-results and compile-time comparison into a repeatable job instead of a hand-assembled one.
  ]
]

#custom-title("Selected Projects")[
  #project-title("CrossCopy", "Cross-platform Device Collaboration Platform", repo: crosscopy-repo)
  - #crosscopy-positioning
  - *Reach.* Ran one Rust core under native front ends in Swift, C\#/WinUI, Kotlin/Compose, and *ArkTS* -- cross-compiling the core to OpenHarmony targets and linking it through a hand-written NAPI/C-ABI shim -- alongside a web app, a CLI, a TUI, and the daemon.
  - *Contracts.* Generated the Rust, Swift, Kotlin, and .NET IPC clients from one protobuf schema, with drift checking and cross-language wire-contract tests gated in CI.
  - *Authorization.* Separated relationship from permission: trust levels select consent policy but never authorize on their own, and every operation requires a peer-verifiable grant bound to receiver, service, resource, expiry, and usage count, redeemed at a single channel-open point.
  - *Revocation.* Made revocation authority provenance-bound and fail-closed -- an unreachable authority ages its signed snapshot and denies rather than degrades, and adopting local authority is an explicit, warned transition instead of an automatic fallback.
  - *Transport.* Ranked connection candidates by provenance, verified sessions first and relays last, over a bounded and deterministic dial plan; trust is evaluated before reachability, so a revoked peer yields no plan at all however many fresh addresses are cached.
  - *CrossFlow.* Built cross-machine keyboard and mouse sharing with the safety-critical pressed-key state machine centralized in one platform-neutral crate, a dead-man release that drops the grab and every held key if the controller goes silent, and a local escape chord that never needs the network to reclaim a machine.
  - *Failure recovery.* Cut recovery from a controlling machine's death from over ten seconds to *0.99 s* by acting on a read-side signal already being logged and discarded, since QUIC will not fail a write to a silently vanished peer until its idle timeout expires.
  - *Verification.* Ran a seven-tier conformance ladder from pure model up to two isolated containers over real transport, under the standing rule that a new tier must be shown to fail before it is trusted to pass -- and downgraded a tier that had been overstating its own coverage.
  - *Interop.* Verified LocalSend protocol compatibility against official clients on iPad, iPhone, Ubuntu, and Huawei tablets over a real LAN, including rejection of a mismatched certificate fingerprint with no insecure fallback.

  #project-title("Kunkun", "AI Workflow and Plugin Platform", repo: kunkun-repo)
  - #kunkun-positioning
  - *Capability broker.* Put every host API method behind a typed policy registry -- *146 methods*, each tagged with its trust lane and required permission -- that fails closed on anything unregistered, with capability keys typed so no call site can invent a permission string.
  - *Sandbox policy.* Made runtime selection a correctness rule rather than a preference: a runtime is eligible only if it can enforce every declared capability at least as narrowly as declared, so a runtime that cannot express scoped environment, subprocess, or network limits is rejected instead of silently widening them.
  - *One source of truth.* Derived filesystem and network sandbox scope from the plugin's own declared permissions rather than making them separate knobs, so the host API layer and the process sandbox cannot disagree, and reduced backend environments to a small allowlist so a broad grant never exposes the user's shell environment.
  - *Path safety.* Authorized filesystem access twice, once on the requested path and again on its resolved target, resolving the nearest existing ancestor for writes so a symlinked parent directory cannot redirect a write outside the authorized root.
  - *Composition.* Let one plugin call another's service under composed permissions: the caller contributes access to its own resources, the provider contributes its scoped tool access, and anything else requires both -- so a conversion provider can own its binary while the caller owns the files, and neither inherits the other's grant.
  - *Isolation.* Gave each plugin window an exact IPC channel allowlist rather than a prefix match, admitted backend relay channels only after a one-time host-issued token, and served plugin assets through a protocol handler that checks containment before and after link resolution.
  - *Portability.* Kept the core shell-agnostic and enforced it with a custom lint rule that resolves filesystem paths instead of import text, so one runtime backs the desktop app, a headless host, a CLI, and a web console.
  - *Agents.* Gave the agent no privileged path -- it calls tools through the same broker and grants as any plugin -- while integrating *MCP* over four transports, *ACP* agents as ordinary tools, and *Skills* behind progressive disclosure, where the model sees bounded metadata and must request a skill and then each resource, containment-checked and size-capped, rather than reading the filesystem.
  - *Credential brokering.* Kept model-provider API keys out of plugins entirely by routing access through one shell-neutral decision point that resolves no credential until ordered route, protocol, and grant checks have all passed.
  - *kkrpc.* Created *kkrpc*, a published type-safe bidirectional RPC library spanning *15 transports*, with per-call timeouts and cancellation, structured error propagation, callback release for cross-process cleanup, and async-iterable streaming over a windowed pull-credit protocol that treats peer credit as untrusted input; reference clients in Python, Go, Rust, and Swift, with broker transports exercised against real Redis, RabbitMQ, Kafka, and NATS in CI.
  - *Tracing.* Treated the desktop app as a distributed system: implemented W3C trace context from scratch and propagated it through RPC message metadata with no change to public method signatures, so plugin-to-host calls across workers, external processes, and backends emit nested spans, exported by a hand-written OTLP writer under service names that keep each plugin and backend distinct.

  #project-title("tauri-plugin-clipboard", "Open-source Tauri Plugin", repo: "github.com/CrossCopy/tauri-plugin-clipboard")
  - Multi-format clipboard access -- text, image, files, HTML, and RTF -- with change monitoring for Tauri desktop applications; adopted across the Tauri ecosystem with *121K crates.io and 54K npm downloads*.
]

#custom-title("Education & Publications")[
  #education-full
]

#custom-title("Skills")[
  #skills()[
    - #language-skills
    - *Native platforms:* Swift (macOS/iOS), Kotlin (Android), C\# (Windows), ArkTS (HarmonyOS), shared Rust core via FFI/NAPI
    - *AI & Agents:* agent runtimes, MCP, ACP, Agent Skills, RAG with hybrid full-text and vector retrieval, capability-scoped tool access
    - *Distributed Systems:* event-driven architecture, NATS, gRPC, P2P/QUIC, cross-language wire contracts, streaming backpressure
    - *Data:* PostgreSQL, SQLite/libSQL, schema-driven code generation, replayable event history
    - *Platform & Reliability:* AWS, Docker, Terraform, Pulumi, OpenTelemetry, Grafana, distributed tracing, performance measurement
    - *Application:* React/Next.js, SvelteKit, Electron, Node.js/Bun
  ]
]
