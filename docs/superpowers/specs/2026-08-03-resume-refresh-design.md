# Resume Refresh Design

## Goal

Refresh Huakun Shen's resume around two current flagship projects, CrossCopy and Kunkun V2, while strengthening the Bitlake experience with PolyQuant, a closed-source Polymarket quantitative research and trading platform. Preserve a comprehensive master resume and produce role-focused application variants.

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
- Real-time Binance and Polymarket ingestion, NATS JetStream/KV transport, shared cross-language schemas, historical SQLite/Parquet/S3 data workflows, and a unified trade store.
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

### Master

Keep education, research publications, major work experience, CrossCopy, Kunkun V2, selected older roles, and a structured skills inventory. Give PolyQuant two or three Bitlake bullets: one for the real-time/research platform, one for backtest-to-execution rigor, and one for MCP plus the event-centric AI/news architecture. It may extend beyond one page because it is the canonical fact bank from which future variants are cut.

### AI / Developer Tools

Lead with a concise profile and the two flagship projects. Give Kunkun slightly more space than CrossCopy. Highlight agent runtime, MCP/ACP, plugin services, typed RPC, permission gating, local RAG/file search, and desktop architecture. Use PolyQuant's MCP and news-to-event RAG/LLM ensemble architecture as the strongest AI-oriented Bitlake bullet and keep its trading infrastructure as proof of production ownership.

### Backend / Platform

Give CrossCopy and Bitlake the most space. Highlight Rust/Go/TypeScript, QUIC/P2P, transport selection, identity/authorization, service boundaries, event-driven services, data pipelines, observability, and cloud infrastructure. For PolyQuant, prioritize WebSocket ingestion, NATS JetStream/KV, cross-language schemas, SQLite/Parquet/S3 data workflows, and consistent backtest/paper/live interfaces; compress the news/RAG system to a short secondary clause or omit it if space is tight.

### General SWE

Balance Intel, Bitlake, CrossCopy, and Kunkun. Use less specialist jargon and prioritize ownership, cross-platform delivery, reliability, performance, and collaboration. Represent PolyQuant with one blended bullet covering end-to-end ownership of a real-time data, quantitative research, AI analysis, and automated execution platform without niche strategy terminology.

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
