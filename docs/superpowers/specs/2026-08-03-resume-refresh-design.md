# Resume Refresh Design

## Goal

Refresh Huakun Shen's resume around two current flagship projects, CrossCopy and Kunkun V2, while preserving a comprehensive master resume and producing role-focused application variants.

## Source of truth

- Existing resume repository content and prior application variants.
- `CrossCopy/CrossCopy`, branch `feat/crossflow`, especially RepoWiki, architecture documents, project history, and the latest CrossFlow commit.
- `HuakunShen/kunkun`, branch `v2`, especially RepoWiki and architecture documents.
- Current career context supplied by the user.

Implemented capabilities may be stated directly. Roadmap-only work must either be omitted or described as architecture/design work rather than shipped behavior.

## Employment framing

Bitlake is presented as one full-time role:

- Title: `Founding Engineer & Architect`
- Dates: `Jan 2024 - Present`
- No part-time, advisor, or transition qualifier.

The bullets emphasize end-to-end ownership of trading infrastructure, distributed systems, real-time data, quantitative tooling, AWS, observability, and delivery.

## Deliverables

1. `resume.typ`: comprehensive master resume, intentionally longer than a normal application resume and containing the strongest defensible material.
2. `variants/resume-ai-developer-tools.typ`: one-page-first AI Agent / Developer Tools / Desktop Systems version.
3. `variants/resume-backend-platform.typ`: one-page-first Backend / Platform / Distributed Systems version.
4. `variants/resume-general-swe.typ`: one-page-first General SWE version suitable for large US technology companies.
5. Compiled PDFs for all four sources.

## Content strategy

### Master

Keep education, research publications, major work experience, CrossCopy, Kunkun V2, selected older roles, and a structured skills inventory. It may extend beyond one page because it is the canonical fact bank from which future variants are cut.

### AI / Developer Tools

Lead with a concise profile and the two flagship projects. Give Kunkun slightly more space than CrossCopy. Highlight agent runtime, MCP/ACP, plugin services, typed RPC, permission gating, local RAG/file search, and desktop architecture. Keep Bitlake as proof of production ownership.

### Backend / Platform

Give CrossCopy and Bitlake the most space. Highlight Rust/Go/TypeScript, QUIC/P2P, transport selection, identity/authorization, service boundaries, event-driven services, data pipelines, observability, and cloud infrastructure.

### General SWE

Balance Intel, Bitlake, CrossCopy, and Kunkun. Use less specialist jargon and prioritize ownership, cross-platform delivery, reliability, performance, and collaboration.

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
