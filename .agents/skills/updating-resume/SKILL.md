---
name: updating-resume
description: Use when adding a project to, rewriting, or tailoring Huakun's resume in ~/Dev/resume — including cutting a variant for a specific role, company, or job posting.
---

# Updating the Resume

## Overview

This resume is **evidence-first**: every claim traces to code or docs a skeptical reader could open. The differentiator is not adjectives about architecture — it is measured engineering results and architectural guarantees that are hard to fake.

The failure mode this guards against: writing plausible-sounding bullets from memory or from the previous resume, without opening the source. That is how broken links, inflated titles, and unsupported claims got in.

## Repo layout

| Path | Role |
|---|---|
| `resume.typ` | **Master.** Long by design. The fact bank every variant is cut from. Never trimmed for length. |
| `variants/*.typ` | Role-targeted. One page. Selections from master. |
| `okx/`, `binance/` | **Per-company one-offs.** A resume for one specific employer goes here, not in `variants/`. |
| `shared/common.typ` | Shared identity, positioning strings, `education-*`, `language-skills`, `project-title()`. **Editing this changes all four documents at once.** |
| `docs/superpowers/specs/` | Original design spec. Useful background; this skill supersedes it where they conflict. |
| `resume-2025.tex`, `resume-frontend.tex` | Superseded older versions. Useful for recovering detail on Intel / Inossem / the TA role; confirm anything that conflicts with current text. |
| `docs/interview-preparation.md` | Question bank. Not a claims doc. |

Variant targets — the skill must tell you this, because filenames do not:

| Variant | Target |
|---|---|
| `resume-general-swe.typ` | General SWE, **large US technology companies**. Least jargon. |
| `resume-backend-platform.typ` | Backend / platform / distributed systems. |
| `resume-ai-developer-tools.typ` | AI agents / developer tools / desktop systems. |

New role variant: `variants/resume-<slug>.typ`. New company one-off: `<company>/resume-<company>.typ`.

In `shared/common.typ`:
- `crosscopy-public` — flip to `true` when `CrossCopy/CrossCopy` goes public; all four files pick up the link.
- `project-title(name, tagline, repo:)` — renders the URL as **visible text**, not just an anchor, so it survives printing and ATS extraction. Omit `repo:` for closed-source projects rather than linking a private repo.
- `kunkun-positioning` embeds a **live star count**. It decays. It is the only place that number is written.

## Workflow

1. **Establish paths.** `project-paths.md` lists known ones. A path the user supplied, or one you can `ls`, is confirmed — don't burn a round-trip. Ask only for projects you cannot locate, and for anything not listed. Some work exists only on `ssh ufo` under `~/dev`.
2. **Survey with subagents.** Repos are too large to read inline. Use the template in `research-method.md`. Launch independent repos in parallel.
3. **Apply the inclusion gate** (below) before writing anything.
4. **Write into master first**, using grouped bold lead-ins (`*Ownership.*`, `*Transport.*`, …). Flat lists of fifteen bullets are unreadable and impossible to cut variants from.
5. **Record what you learned** — append new sourced facts to `verified-facts.md`. This is not optional; skipping it is why the next agent re-derives or invents.
6. **Propagate**, then **audit**, then **verify** (all below).

## Inclusion gate

Editorial rules are claim-level and cannot stop a project that shouldn't be on the resume at all. Before writing a project entry, require **all** of:

- The survey returns implemented behavior, not just structure. A workspace skeleton, an `init` commit, a config file, and a directory layout are **not** achievements, even though a survey will honestly cite them with real `file:line`.
- At least one claim survives the number-type table below, *or* states an architectural guarantee with enforcement code behind it.
- The project is distinguishable from a tutorial. "Set up a monorepo with pnpm and Turbo" describes thousands of repos.

If a survey comes back scaffold-only, say so plainly and recommend leaving it off until there is something to claim. Adding a hollow entry costs more than omitting it: it invites a question the candidate cannot answer well.

## Editorial rules

**Evidence.** Every claim must be traceable to a `file:line`. If a survey cannot point to one, the claim does not go in. When a survey produces a claim you use, its citation goes into `verified-facts.md` — that file is the audit trail, since `resume.typ` carries no source comments.

**Never invent a number.** Not even when asked to. Real numbers exist in the repos' own docs — go find them. If none exists, write the claim without a number or drop it.

| Number type | Verdict |
|---|---|
| Measured engineering results (accuracy, latency, recovery time, data scale, coverage) | **Use.** Strongest material. |
| External adoption — package downloads | **Use.** Downloads beat stars: a download is a production install. |
| GitHub stars | Only if ≥1K. Below that it advertises small scale. |
| Commit counts, test counts, lines of code | **Never.** Vanity metrics; informed readers discount them. |
| PnL, returns, Sharpe, annualized % | **Never.** Unverified backtest numbers move the conversation from his strengths to his weaknesses, and invite "show me the live results." |

**IMPLEMENTED vs PLANNED.** Surveys must tag both. Roadmap docs, `plan.md`, `Status: Proposed`, and untracked (`??` in `git status`) directories are not shipped work. Also ask what "shipped" means for a private repo with no release surface — merged to a branch is not released, and "built" implies more than merged.

**Match the verb to the evidence.** He *compiled benchmark suites, root-caused regressions, and built the automation*; the compiler team fixed the compiler. "Optimized Quartus" is a different, larger claim. Check verbs against `verified-facts.md`, not against the previous resume's phrasing.

**Prefer guarantees over inventories.** "A runtime is eligible only if it can enforce every declared capability at least as narrowly as declared" beats a list of supported runtimes.

**Self-caught bugs are assets.** Finding and retracting your own wrong result is rare and credible. Write those up.

**Verify links before writing them.** `gh repo view <owner>/<repo> --json isPrivate,stargazerCount`. A private repo renders as 404 for a recruiter — worse than no link.

**Titles match reality.** Internships stay internships. Background checks resolve job titles.

**Tailoring** changes which evidence appears and how much detail it gets. A variant may sharpen a project's tagline toward the role, but the product must stay recognizably the same thing across all files.

## Propagate

Several numbers appear in three or four documents (`125 GB`, `140K+`, `121K`, the star count in `shared/common.typ`). Updating one file and stopping leaves the others publishing a figure you just proved wrong. After changing any number or claim:

```bash
cd ~/Dev/resume && grep -rn "<the old value>" resume.typ variants/ shared/
```

Master is canonical. If a variant disagrees with master on a fact, master wins.

## Audit

The repo does not perfectly obey these rules — earlier versions predate them. When touching a file, check the text already in it against `verified-facts.md`'s per-repo **Do not claim** lists and against the verb rule above.

Scope negatives correctly: a do-not-claim entry is filed under the repo it came from. "Tauri is not Kunkun's desktop shell" does not mean Tauri is absent from his experience — `tauri-plugin-clipboard` is real and Tauri legitimately appears in a skills line.

## Verify

Compiling proves nothing about layout, and rendering nothing about the deliverable. Do all three:

```bash
cd ~/Dev/resume
S=/tmp/resume-check && rm -rf $S && mkdir -p $S          # clean, or stale pages survive
typst compile --root . resume.typ resume.pdf
typst compile --root . --format png --ppi 110 resume.typ "$S/master-{p}.png"
for v in variants/*.typ; do
  n=$(basename "$v" .typ)
  typst compile --root . "$v" "variants/$n.pdf"
  typst compile --root . --format png --ppi 110 "$v" "$S/$n-{p}.png"
done
ls $S
```

Then **Read the PNGs**. Check for orphan pages (a lone bullet followed by whitespace), overflow, clipped text, and awkward breaks.

- PDFs are gitignored but they are what actually gets sent. Regenerating them is part of finishing, not optional.
- Avoid hard `#pagebreak()` — content changes turn it into a near-empty page. It was removed for this reason.
- Variants target one page. Two is allowed only when the extra page carries evidence that materially helps — never to hold padding. Master has no limit.

## Red flags — stop and re-check

- About to write a bullet without having opened the source
- About to reuse a claim from the previous resume version because it "sounds right"
- A number whose origin you cannot name
- A link you have not resolved
- Writing a design doc's aspiration, or a scaffold, as shipped behavior
- Finished editing without appending to `verified-facts.md`
- Finished without regenerating the PDFs

## Supporting files

- `project-paths.md` — where each project lives, plus branch and staleness caveats
- `research-method.md` — the subagent survey prompt template, and why each constraint exists
- `verified-facts.md` — facts already confirmed, with sources. **Append to it as you work.**
