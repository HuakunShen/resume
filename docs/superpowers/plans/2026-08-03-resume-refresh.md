# Resume Refresh Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** Produce a comprehensive Typst master resume and three role-focused application variants centered on CrossCopy, Kunkun, and Bitlake/PolyQuant, then compile and visually verify every PDF.

**Architecture:** Keep contact information and reusable education/project metadata in a small shared Typst module. The master is the canonical fact bank; each variant is an independently edited one-page-first composition rather than a fragile conditional template. Final PDFs live in `output/pdf/`, with temporary page renders under `tmp/pdfs/`.

**Tech Stack:** Typst, `simple-technical-resume`, Poppler (`pdfinfo`, `pdftoppm`, `pdftotext`), Git.

## Global Constraints

- Bitlake title and dates are exactly `Founding Engineer & Architect | Jan 2024 - Present`.
- CrossCopy facts are sourced from `feat/crossflow`; Kunkun facts are sourced from `v2`; PolyQuant facts are sourced primarily from `v3`.
- Do not expose the private PolyQuant repository or strategy-sensitive implementation details.
- State implemented execution/data capabilities directly; describe the news/RAG/LLM workflow with `architected` or `designed and prototyped`, not `built and deployed`.
- Preserve all existing OKX and Binance resume sources unchanged.
- Master may exceed two pages; application variants are one-page-first and may use a second page only when readability would otherwise suffer.
- All four PDFs must compile, render without clipping or overlap, and contain their intended ATS terms as extractable text.

---

### Task 1: Shared Typst Content and Build Layout

**Files:**
- Create: `shared/common.typ`
- Create: `variants/`
- Create: `output/pdf/`

**Interfaces:**
- Produces: exported contact constants, `resume-style`, and reusable education blocks consumed by all four resumes.

- [ ] **Step 1: Define shared contact and layout values**

Create `shared/common.typ` with `name`, `email`, `github`, `linkedin`, `personal-site`, a `resume-style` value wrapping `resume.with`, and compact/full education content functions.

- [ ] **Step 2: Verify every exported symbol has one consumer**

Run: `rg '^(#let|#import)' shared/common.typ resume.typ variants`

Expected: all sources import `shared/common.typ`, and no contact value is duplicated in a new variant.

### Task 2: Comprehensive Master Resume

**Files:**
- Modify: `resume.typ`

**Interfaces:**
- Consumes: shared contact/layout and education blocks from `shared/common.typ`.
- Produces: the canonical resume fact bank used to edit future variants.

- [ ] **Step 1: Replace the legacy master structure**

Compose an answer-first profile, Bitlake/PolyQuant, Intel, Inossem, University of Toronto teaching, CrossCopy, Kunkun, education/publications, and a focused skills inventory.

- [ ] **Step 2: Audit factual language**

Run: `rg -n 'deployed|production|roadmap|planned|Present|Part-time|Advisor|polyquant|PolyQuant' resume.typ`

Expected: Bitlake is `Present`; no part-time/advisor label exists; PolyQuant is not linked; roadmap work is not claimed as deployed.

- [ ] **Step 3: Compile the master**

Run: `typst compile resume.typ output/pdf/resume-master.pdf`

Expected: exit code 0 and a non-empty PDF.

### Task 3: AI / Developer Tools Variant

**Files:**
- Create: `variants/resume-ai-developer-tools.typ`

**Interfaces:**
- Consumes: shared contact/layout and compact education blocks.
- Produces: application resume emphasizing Kunkun, CrossCopy, MCP/ACP, agent runtime, permissions, typed RPC, and AI-assisted PolyQuant analysis.

- [ ] **Step 1: Write the role-focused source**

Lead with Kunkun and CrossCopy evidence, retain concise Bitlake ownership and Intel performance work, and include searchable AI/developer-tool terms without a keyword dump.

- [ ] **Step 2: Compile the variant**

Run: `typst compile --root . variants/resume-ai-developer-tools.typ output/pdf/resume-ai-developer-tools.pdf`

Expected: exit code 0 and a non-empty PDF.

- [ ] **Step 3: Confirm intended ATS vocabulary**

Run: `pdftotext output/pdf/resume-ai-developer-tools.pdf - | rg 'MCP|ACP|agent|plugin|RPC|Electron|SvelteKit|Rust'`

Expected: every major positioning term is present in extractable text.

### Task 4: Backend / Platform Variant

**Files:**
- Create: `variants/resume-backend-platform.typ`

**Interfaces:**
- Consumes: shared contact/layout and compact education blocks.
- Produces: application resume emphasizing QUIC/P2P, service boundaries, event-driven systems, NATS/RabbitMQ, Go/Rust/TypeScript, data pipelines, observability, and AWS.

- [ ] **Step 1: Write the role-focused source**

Give CrossCopy and Bitlake the largest evidence budget; keep Kunkun as proof of multi-runtime platform design and Intel as proof of performance engineering.

- [ ] **Step 2: Compile the variant**

Run: `typst compile --root . variants/resume-backend-platform.typ output/pdf/resume-backend-platform.pdf`

Expected: exit code 0 and a non-empty PDF.

- [ ] **Step 3: Confirm intended ATS vocabulary**

Run: `pdftotext output/pdf/resume-backend-platform.pdf - | rg 'QUIC|P2P|NATS|RabbitMQ|Go|Rust|TypeScript|OpenTelemetry|AWS'`

Expected: every major positioning term is present in extractable text.

### Task 5: General SWE Variant

**Files:**
- Create: `variants/resume-general-swe.typ`

**Interfaces:**
- Consumes: shared contact/layout and compact education blocks.
- Produces: balanced application resume emphasizing ownership, cross-platform delivery, reliability, performance, and collaboration.

- [ ] **Step 1: Write the balanced source**

Represent Bitlake, Intel, CrossCopy, and Kunkun in plain technical language; include Inossem only if it improves the narrative without forcing unreadable density.

- [ ] **Step 2: Compile the variant**

Run: `typst compile --root . variants/resume-general-swe.typ output/pdf/resume-general-swe.pdf`

Expected: exit code 0 and a non-empty PDF.

- [ ] **Step 3: Confirm core ATS vocabulary**

Run: `pdftotext output/pdf/resume-general-swe.pdf - | rg 'software|distributed|cross-platform|performance|TypeScript|Python|Rust|Go'`

Expected: the balanced engineering terms are present in extractable text.

### Task 6: PDF and Repository Verification

**Files:**
- Inspect: `output/pdf/*.pdf`
- Create temporarily: `tmp/pdfs/*.png`

**Interfaces:**
- Consumes: all four compiled PDFs.
- Produces: verified page counts, visual renders, ATS extracts, and a scoped final diff.

- [ ] **Step 1: Recompile all sources from a clean output directory**

Run each of the four `typst compile` commands above after removing only generated files under `output/pdf/` and `tmp/pdfs/`.

Expected: four exit-code-0 compilations.

- [ ] **Step 2: Inspect page counts and metadata**

Run: `for f in output/pdf/*.pdf; do pdfinfo "$f" | rg '^(Pages|Page size|File size)'; done`

Expected: master is two or more readable pages; each application variant is one-page-first, with no zero-byte file.

- [ ] **Step 3: Render every page**

Run: `for f in output/pdf/*.pdf; do pdftoppm -png -r 150 "$f" "tmp/pdfs/$(basename "$f" .pdf)"; done`

Expected: one PNG per PDF page and no rendering errors.

- [ ] **Step 4: Visually inspect all rendered pages**

Check contact header, section hierarchy, wrapping, margins, page breaks, bullets, links, and bottom-of-page clipping. Revise and rerun Steps 1-4 until no defect remains.

- [ ] **Step 5: Run text and repository audits**

Run: `for f in output/pdf/*.pdf; do pdftotext "$f" - | rg -q 'Huakun Shen|Bitlake|University of Toronto'; done`

Run: `git diff --check && git status --short && git diff -- okx binance`

Expected: all PDFs contain identity/employment/education text, no whitespace errors exist, and old tailored sources have no diff.

- [ ] **Step 6: Review deliverables against the design**

Compare every deliverable and positioning rule in `docs/superpowers/specs/2026-08-03-resume-refresh-design.md` against the final sources and PDFs. Fix any missing requirement before reporting completion.
