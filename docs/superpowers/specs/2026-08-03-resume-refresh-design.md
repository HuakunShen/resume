# Resume Refresh Design

## Goal

Refresh Huakun Shen's resume around two current flagship projects, CrossCopy and Kunkun, while strengthening the Bitlake experience with PolyQuant, a closed-source Polymarket quantitative research and trading platform. Preserve a comprehensive master resume and produce role-focused application variants.

## Source of truth

- Existing resume repository content and prior application variants.
- `CrossCopy/CrossCopy`, branch `feat/crossflow`, especially RepoWiki, architecture documents, project history, and the latest CrossFlow commit.
- `HuakunShen/kunkun`, branch `v2`, especially RepoWiki and architecture documents.
- `HuakunShen/polyquant`, primarily branch `v3` because it is newer than `v2`, supplemented by the richer `v2` RepoWiki where it documents shared infrastructure and research history.
- Prior PolyQuant/PolyInsight discussions covering its MCP interface and event-centric news/RAG architecture.
- Current career context supplied by the user.

Implemented capabilities may be stated directly. Roadmap-only work must either be omitted or described as architecture/design work rather than shipped behavior.

## Employment framing

Bitlake is presented as one full-time role:

- Title: `Founding Engineer & Architect`
- Dates: `Jan 2024 - Present`
- No part-time, advisor, or transition qualifier.

The bullets emphasize end-to-end ownership of trading infrastructure, distributed systems, real-time data, quantitative tooling, AI-assisted market intelligence, AWS, observability, and delivery.

### PolyQuant treatment

PolyQuant is presented as the final major project within Bitlake, not as a linked open-source personal project. The resume does not expose the private repository or implementation-sensitive trading details.

Strong completed material includes:

- A polyglot Python/Go/TypeScript/Rust monorepo for Polymarket research and trading.
- Real-time Binance and Polymarket ingestion, event-driven transport, versioned cross-language contracts, replayable market history, and a unified order/trade model.
- Walk-forward research, realistic fee/fill modeling, backtest/paper/live execution paths, model/version tracking, operational dashboards, and MCP-accessible market analysis.

The AI/news system is described as architecture rather than a deployed production claim: an event-centric workflow that indexes breaking news, retrieves related Polymarket events through RAG, asks multiple LLMs for calibrated probability estimates, compares the ensemble estimate with market price, and emits risk-bounded trade signals with take-profit and stop-loss controls. Use `architected` or `designed and prototyped`, not `built and deployed`, unless the implementation is completed before application.

Avoid headline return or projected-PnL claims. The repository documents look-ahead audits, execution-friction findings, and live/backtest divergence; those are better used in interviews as evidence of research rigor than as promotional resume metrics.

## Deliverables

1. `resume.typ`: comprehensive master resume, intentionally longer than a normal application resume and containing the strongest defensible material.
2. `variants/resume-ai-developer-tools.typ`: one-page-first AI Agent / Developer Tools / Desktop Systems version.
3. `variants/resume-backend-platform.typ`: one-page-first Backend / Platform / Distributed Systems version.
4. `variants/resume-general-swe.typ`: one-page-first General SWE version suitable for large US technology companies.
5. Compiled PDFs for all four sources.

## Content strategy

### Editorial standard

Every line must answer at least one hiring-relevant question: what system was built, what difficult problem it solves, what architectural judgment it demonstrates, or what external outcome validates it. Internal codebase size and routine implementation choices are not evidence of impact by themselves.

- Lead with the product/system and its value; use technologies only as supporting evidence.
- Prefer understandable platform capabilities over internal inventory. Delete details such as crate counts, storage adapters, common wire protocols, and file formats unless a target role specifically makes them important.
- Use the `1.3K+ GitHub stars` signal once for Kunkun, then spend the remaining bullets proving architecture and engineering depth.
- Keep project language consistent across variants. Tailoring changes emphasis and detail, not the underlying product definition.
- Keep one-page variants selective. Omit a generic profile when the same positioning is already evident from the first experience and project entries.
- Keep experience in reverse chronological order whenever multiple historical roles appear.

### Canonical project positioning

**CrossCopy** is a cross-platform device collaboration platform intended to make computers, phones, and servers across Windows, macOS, Linux, iOS, Android, and HarmonyOS work as one environment. Resume evidence should focus on:

- Cross-platform data and clipboard synchronization, secure file transfer and remote access, and shared keyboard/mouse control across operating systems.
- A unified identity, trust, authorization, session, and service model rather than feature-specific point-to-point connections.
- Direct LAN/P2P connectivity first and relay fallback when direct connectivity is unavailable.
- A daemon-centered policy-enforcement architecture with auditable, capability-scoped access where the role makes that detail valuable.

Do not use crate counts as a scale proxy. Mention QUIC only where networking depth is directly relevant, and do not list ordinary protocols as accomplishments.

**Kunkun** is an AI workflow and plugin platform evolved from an open-source app launcher with approximately 1.3K GitHub stars. Resume evidence should focus on:

- Agents invoking native tools and extensions, while plugins can compose models, agents, and reusable workflows.
- A permissioned capability layer unifying built-in tools, plugins, MCP servers, ACP agents, and Skills.
- `kkrpc` as original type-safe bidirectional RPC infrastructure across isolated processes and external runtimes, without enumerating every transport.
- Local ownership, approvals, resumable execution, and auditable agent/tool access where space and role relevance allow.

Do not promote Electron/SvelteKit, libSQL/Drizzle, or file-indexing implementation details above the platform architecture. Framework names may appear once as supporting context or in Skills.

### Skills standard

Language order must reflect actual fluency: `TypeScript/JavaScript, Python, Rust, SQL, Go`. Do not list Java or C. Do not lead a Backend version with Go, and do not imply equal fluency across all languages.

Each targeted Skills section should contain roughly 12-18 demonstrable, role-relevant technologies or engineering areas. Exclude low-signal inventory such as HTTP, WebSocket, SSH, Parquet, S3, duplicate SQLite/libSQL entries, and routine implementation details. High-signal candidates include agent systems, MCP/ACP, RAG, plugin runtimes, distributed/event-driven systems, P2P/QUIC, React/Next.js, SvelteKit, Electron, Node.js/Bun, PostgreSQL, NATS/RabbitMQ, AWS, Docker, and OpenTelemetry, selected per version.

### Master

Keep education, research publications, major work experience, CrossCopy, Kunkun, selected older roles, and a structured skills inventory. Give PolyQuant two or three Bitlake bullets: one for the real-time/research platform, one for backtest-to-execution rigor, and one for MCP plus the event-centric AI/news architecture. It may extend beyond one page because it is the canonical fact bank from which future variants are cut.

### AI / Developer Tools

Lead with the two flagship projects rather than a generic profile. Give Kunkun slightly more space than CrossCopy. Highlight agent runtime, MCP/ACP, plugin services, typed RPC, permission gating, and desktop architecture. Use PolyQuant's MCP and news-to-event RAG/LLM ensemble architecture as the strongest AI-oriented Bitlake bullet and keep its trading and execution infrastructure as proof of production ownership.

### Backend / Platform

Give CrossCopy and Bitlake the most space. Highlight the device/session/authorization model, P2P and relay transport selection, service boundaries, event-driven systems, execution reliability, observability, and cloud infrastructure. For PolyQuant, prioritize high-throughput market data, cross-language contracts, consistent backtest/paper/live interfaces, idempotent order state, partial-fill handling, and reconciliation. Specific technologies such as QUIC, NATS, PostgreSQL, AWS, and OpenTelemetry support the narrative but must not become an inventory dump.

### General SWE

Balance Intel, Bitlake, CrossCopy, and Kunkun. Use less specialist jargon and prioritize ownership, cross-platform delivery, reliability, performance, and collaboration. Represent PolyQuant with one blended bullet covering end-to-end ownership of real-time data, quantitative research, AI analysis, and automated execution without niche strategy terminology. Describe Intel's target as compiled-design Fmax rather than ambiguous "compiler frequency."

## Layout

- Preserve the existing Typst resume package and its ATS-friendly single-column structure.
- Use shared data/components where practical so facts remain consistent across variants.
- Master may be two pages or more; application variants target one page but may extend to two if necessary to keep meaningful evidence.
- Use concise headings, consistent date formatting, and text-based links.

## Verification

- Compile every Typst source without errors.
- Use `pdfinfo` to confirm page counts and metadata.
- Render every page to PNG with Poppler and visually inspect for clipping, overlap, awkward page breaks, and unreadable density.
- Extract text from each PDF to check that important ATS terms and links are present.
- Review `git diff` to ensure older application-specific files remain untouched unless a shared dependency requires an update.
