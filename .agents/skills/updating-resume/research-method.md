# Research method

These repos are hundreds of thousands of lines. Reading them inline burns the context you need for writing. Dispatch a read-only survey subagent per repo, in parallel.

## Why the constraints in the template matter

Each line in the template below exists because omitting it produced a specific bad outcome:

- **`file:line` required** — without it, agents return confident summaries of things that are not in the code.
- **IMPLEMENTED vs PLANNED tag** — repos are full of design docs, `Status: Proposed`, and untracked WIP. Without the tag, aspiration reads as shipped.
- **Exclude PnL explicitly** — otherwise the agent leads with return figures, which are unusable.
- **"Flag scaffolds"** — dead template directories (an untouched Tauri scaffold, an empty research dir) otherwise get reported as capabilities.
- **"Prefer guarantees over feature inventories"** — otherwise you get a feature list, and feature lists do not differentiate.

## Template

```
Read-only survey. Do NOT modify any file.

Survey `<path>` (<one-line description>) and extract facts that could support a
software-engineering resume. The goal is a comprehensive fact bank, so be thorough.

Focus on:
1. <Architecture — core abstractions, guarantees the system makes>
2. <The subsystem that is the project's real differentiator>
3. <Cross-platform / runtime reach — for EACH target, is it a real app or a scaffold?>
4. <Testing and verification — what is actually verified end to end>
5. Anything measured — benchmarks, latency, accuracy, throughput, data volume. Quote the source.
6. Notable engineering decisions with a documented rationale, especially where a
   tradeoff was analyzed and recorded.

Rules for what you report back:
- Report ONLY things you can point to with a file path and line number.
- Distinguish clearly IMPLEMENTED/MEASURED vs PLANNED/ASPIRATIONAL (roadmap, TODO, design-only).
- Flag anything that looks like a scaffold or abandoned directory so it is not overclaimed.
- EXCLUDE all profit/loss/return/Sharpe/annualized-return numbers — they are deliberately
  unusable for this purpose. Do not report them.
- Prefer architectural guarantees and measured engineering results over feature inventories.

Return a structured list: each item = one claim, evidence (file:line), IMPLEMENTED/PLANNED tag.
End with a short "strongest resume material, ranked" section.
```

For a remote host, add: verify reachability first with a short-timeout `ssh -o ConnectTimeout=10 -o BatchMode=yes`; stop and report if it needs an interactive password; read-only, no git state changes.

## Reading the results

**Take the "do not claim" section seriously.** The surveys have contradicted claims already in the resume more than once. That is the point of running them.

**Expect the survey to correct you, including corrections you made yourself.** One example: `gRPC` was removed from a variant's skills after a survey found no first-party use in the quant repos — but a later survey found CrossCopy's entire local-control plane is gRPC. Scope a negative finding to the repo it came from before acting on it globally.

**Where an agent flags a number as unbacked, believe it.** A latency figure that appears only in a planning document, with no checked-in benchmark output, is not a number you can defend in an interview. Prefer a measured accuracy figure over an unmeasured latency one.

## Filling gaps the code cannot answer

Employment facts — team size, division of labor, part-time vs full-time, job title, equity, whether a project was work or personal — are not in the repo. Ask. Getting these wrong is worse than a weak bullet:

- Team size and role scope determine whether breadth reads as ownership or as inflation.
- Title accuracy survives background checks; "Software Engineer" where the record says "Intern" does not.
- Work-vs-personal determines whether material belongs in Experience or Projects.
