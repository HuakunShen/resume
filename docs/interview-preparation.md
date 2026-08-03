# Interview Preparation: Bitlake, PolyQuant, CrossCopy, and Kunkun

This is a question bank, not a script to memorize. Prepare a direct answer for every **P0** question and at least an outline for every **P1** question. For technical questions, use this order:

1. State the problem and constraint.
2. Give the design decision.
3. Explain why it was chosen over alternatives.
4. Describe one failure mode and its mitigation.
5. End with a measured result, lesson, or next improvement.

Questions and preparation notes are written in English so the file can double as direct interview rehearsal material.

## 0. Facts and numbers to finalize before interviewing

Do not improvise these numbers during an interview. Write down one internally consistent set of facts and label backtest, paper-trading, and live results separately.

| Topic | Exact fact to prepare |
| --- | --- |
| Bitlake team | Team size, your reporting line, who owned product/quant/backend/frontend, and what you personally shipped |
| Bitlake timeline | One consistent title and timeline across resume, LinkedIn, verbal answers, and any background check |
| Production scope | Number of services, accounts/users, exchanges, strategies, instruments, and deployment environments |
| Market-data scale | Symbols/markets followed, message rate, daily data volume, retention, and peak burst rate |
| End-to-end latency | p50/p95/p99 for market/news ingestion → signal → risk check → order submit → exchange acknowledgement |
| Availability | Uptime target or observed uptime; reconnect and recovery time after feed/service failures |
| Execution quality | Fill rate, partial-fill rate, reject rate, cancel/replace rate, slippage, and maker/taker mix |
| Backtest result | Date range, geometric return, drawdown, Sharpe/Sortino/Ulcer, turnover, fees, funding, and leverage |
| Paper/live result | State separately from backtest; never let an interviewer assume simulated PnL was live PnL |
| Strategy capacity | Liquidity constraint, top-of-book participation cap, and estimated capacity before edge decays |
| AI pipeline | News sources, index size, retrieval recall/precision, LLMs used, ensemble method, cost, and latency |
| CrossCopy | Supported OSes, implemented services, tests, crate count, connection success/latency, and direct-vs-relay behavior |
| Kunkun | Number of runtimes/transports/plugins, startup/memory figures, permission model, and implemented AI protocols |

Known research figures worth rechecking against the source before quoting:

- Backtest universe: BTC, ETH, SOL, XRP, and BNB USD-M data using trades/top-of-book/depth-derived features.
- Historical research window: approximately 2024-01-01 to 2026-04-25.
- Execution model discussed in research: maker order one basis point from the reference price, 120-second timeout, two-basis-point fee assumption, reduce-only taker exit with five-basis-point cost, and a 2.5% top-of-book depth participation cap.
- One unlevered result: approximately 2.31% geometric monthly return and -4.96% maximum drawdown.
- One 5x scenario: approximately 10.7% geometric monthly return, -23.35% maximum drawdown, and 0.979 log-equity R² after the modeled financing assumption.

Be ready to explain exactly which version produced each figure, whether it was out-of-sample, and why it should not be interpreted as a guaranteed live return.

## 1. The four project pitches

Prepare each pitch at three lengths: 30 seconds, two minutes, and ten minutes.

### P0 — Bitlake

**“Tell me about your role at Bitlake.”**

Cover: the business problem, why you were a founding engineer/architect rather than only a feature developer, the system you owned end to end, the team boundary, the hardest architectural decision, and one concrete outcome.

Likely follow-ups:

- What did you personally build versus what did the quant researcher or another engineer build?
- Which production decisions were yours?
- What was the system state when you joined, and what changed because of your work?
- What was the most serious production or research mistake?
- Why did you leave or reduce your involvement?

### P0 — PolyQuant

**“Walk me through PolyQuant from incoming data or news to an executed trade.”**

Give one linear flow: exchange/news ingestion → normalization and indexing → event/market retrieval → model analysis → probability ensemble → price/edge calculation → portfolio/risk checks → order state machine → reconciliation and monitoring.

Do not start by listing languages or databases. Establish the trading decision and reliability boundary first.

### P0 — CrossCopy

**“What is CrossCopy, and why is it more than another file-transfer app?”**

Cover: a cross-platform device fabric; device identity, trust, sessions, and channels at the core; File/Clipboard/CrossTunnel/CrossFlow as application services; Rust and QUIC/Iroh; direct connection with relay fallback; and the longer-term secure device/agent access direction.

### P0 — Kunkun

**“What is Kunkun, and what makes it technically different from Raycast or a normal Electron app?”**

Cover: AI workflow and plugin runtime; multiple isolated runtimes; typed bidirectional `kkrpc`; UI and headless plugins; permission broker; MCP/ACP/Skills; encrypted local data; and why Electron is used as a platform host rather than merely a web wrapper.

## 2. PolyQuant: product and system boundary

### P0 questions

1. **What user or business problem was PolyQuant solving?**
   - Separate quantitative research, execution infrastructure, and AI-assisted prediction-market analysis.
   - Explain who consumes the system: researcher, trader, operator, or external AI agent.

2. **Why combine Binance and Polymarket in one platform?**
   - Explain shared ingestion/execution abstractions and the important differences between continuous crypto markets and event-based binary markets.

3. **What was actually in production, what ran in paper trading, and what remained a prototype?**
   - Prepare a precise boundary. Expect the interviewer to ask for a demo, logs, metrics, or a code-level example.

4. **Why was this a polyglot monorepo? Why Python, Go, TypeScript, and Rust?**
   - Python: research/modeling; Go: long-running concurrent collectors/services; TypeScript: APIs, orchestration, dashboards, and MCP; Rust: performance- or safety-sensitive components.
   - Be ready to explain where polyglot complexity was not worth it.

5. **How did you keep behavior consistent across research, backtest, paper, and live execution?**
   - Shared schemas and domain rules, stable strategy interfaces, the same order/risk semantics, deterministic replay, and versioned configuration.

6. **What would you redesign if starting PolyQuant today?**
   - Choose one real simplification, one reliability improvement, and one research-methodology improvement.

### P1 follow-ups

- Who was allowed to create strategies, approve them, and deploy them?
- How were strategy parameters, model versions, and feature definitions versioned?
- How did you reproduce a historical decision after code or data changed?
- What was the smallest useful MVP, and what did you deliberately exclude?
- Why build rather than use an existing execution platform?

## 3. Market-data ingestion and event-driven architecture

### P0 questions

1. **Describe the Binance market-data pipeline.**
   - Be prepared to discuss `aggTrades`, `bookTicker`, depth data, sequence numbers, snapshots plus deltas, reconnects, and stale-data detection.

2. **Describe the Polymarket data model and ingestion path.**
   - Explain event, market, outcome token, condition, resolution criteria, order book, trades, and how identifiers are mapped.

3. **Why did you choose NATS JetStream/KV? Why not Kafka, RabbitMQ, Redis Streams, or direct WebSockets?**
   - Discuss operational weight, fan-out, replay, retention, consumer semantics, key-value state, and expected scale.

4. **What delivery guarantees did the pipeline provide?**
   - Do not claim magical exactly-once behavior. Explain at-least-once delivery, idempotent consumers, deduplication keys, ordering scope, and replay.

5. **How did you recover a local order book after missing messages?**
   - Gap detection, discard/re-snapshot, buffering deltas around the snapshot, sequence validation, and trading suspension while state is uncertain.

6. **How did you define and detect stale market data?**
   - Event time versus receive time, heartbeat, expected update cadence, clock skew, per-symbol thresholds, and a fail-closed execution rule.

7. **How did you separate operational, analytical, and archival data, and why?**
   - Operational state versus analytical history, partitioning, compaction, schema evolution, retention, and replay.

8. **How did you handle backpressure and traffic bursts?**
   - Bounded queues, batching, loss policy by message class, consumer lag alerts, scaling, and protecting the order path from analytical workloads.

9. **How did you guarantee cross-language schema compatibility?**
   - Schema source of truth, code generation or validation, compatibility rules, version fields, golden fixtures, and contract tests.

10. **How would the system behave during an exchange outage or network partition?**
    - No new risk, cancel if safe/possible, mark state unknown, reconnect with backoff/jitter, reconcile from authoritative APIs, then resume explicitly.

### P1 follow-ups

- Why WebSockets instead of polling, and where was polling still necessary?
- How did you avoid a slow consumer affecting the rest of the system?
- What data could be dropped safely? What data could never be dropped?
- How did you partition subjects/streams and choose retention policies?
- How did you migrate schemas without stopping live collectors?
- How did you distinguish exchange timestamp, publisher timestamp, receive timestamp, and processing timestamp?
- How did you monitor consumer lag, reconnect rate, missing sequences, and malformed messages?
- How did you deal with duplicate trades or out-of-order updates?

## 4. Automated order execution

### P0 questions

1. **Walk me through the order state machine.**
   - Intent created → validated → submitted → acknowledged/open → partially filled → filled/canceled/rejected/expired; include unknown and reconciliation states.

2. **How did you prevent duplicate orders when requests timed out or services retried?**
   - Client order IDs/idempotency keys, persistent intent before send, retry rules based on known/unknown state, and authoritative reconciliation.

3. **How did you handle partial fills?**
   - Remaining quantity, cancel/replace decision, risk reservation, average fill price, fee accounting, and the possibility that cancel and fill race.

4. **How did maker order placement work?**
   - Reference price, offset, tick/step/notional filters, post-only behavior if available, timeout, reprice policy, queue-position uncertainty, and taker fallback.

5. **How did you model and control slippage?**
   - Spread, depth, participation cap, volatility, latency, market impact, and difference between backtest assumptions and observed live execution.

6. **What happened when an order request timed out but may have reached the exchange?**
   - This is an “unknown outcome,” not a normal failure. Query by client ID, reconcile open orders/trades/balances, and never blindly resubmit.

7. **How did you reconcile internal positions with the exchange?**
   - WebSocket user stream for fast updates plus periodic REST/account snapshots as the authority; identify and repair drift.

8. **How did Binance and Polymarket execution differ?**
   - Centralized account API versus wallet/signature/CLOB concerns, token approvals and balances, binary-outcome inventory, market resolution, liquidity, and final settlement.

9. **How were exchange rules enforced?**
   - Tick size, step size, minimum notional, position/permission limits, precision-safe decimal arithmetic, and refreshed exchange metadata.

10. **What stops a bad model, duplicate event, or compromised agent from placing unlimited orders?**
    - Defense in depth: model produces intent, deterministic risk engine approves, execution has hard limits, keys have least privilege, and a kill switch exists outside the model path.

11. **How did take-profit and stop-loss orders work for prediction markets?**
    - Explain trigger source, gap risk, liquidity, partial fills, cancel/replace races, and why a binary contract can jump discontinuously after news.
    - Be ready to explain when a stop loss destroys rather than protects expected value.

12. **How would you test the execution system without risking capital?**
    - Pure state-machine tests, exchange simulators, recorded-response replay, paper trading, shadow mode, tiny canary capital, chaos/fault injection, and reconciliation tests.

### P1 follow-ups

- What happens if the process dies between sending the request and persisting the acknowledgement?
- How did you reserve capital for open orders and prevent over-allocation?
- How did you handle cancel/replace atomically when the exchange does not provide atomic semantics?
- How did you distinguish transient, permanent, authentication, rate-limit, and business-rule errors?
- How did you handle nonce, timestamp, signature, or clock-skew failures?
- How did you rotate API keys or wallet credentials without downtime?
- When would you cross the spread instead of waiting as maker?
- How did you calculate realized/unrealized PnL and fees across partial fills?
- What is the authoritative source of truth: command database, event log, exchange, wallet, or some combination?
- How did you prove that “reduce only” could not accidentally increase exposure?

## 5. Latency and performance

### P0 questions

1. **What exactly did “latency” mean in this system?**
   - Break it into source publication, network receive, normalization, queueing, feature/signal computation, risk, submission, exchange acknowledgement, and fill.

2. **How did you measure latency accurately?**
   - Monotonic clocks for local spans, synchronized wall clocks for distributed comparison, trace/correlation IDs, histograms, and p50/p95/p99 rather than averages alone.

3. **Where was the bottleneck?**
   - Prepare one data-backed example. For the news/LLM path, the model call is likely much slower than the order gateway; explain why optimizing the wrong stage does not help.

4. **What latency was acceptable for Binance strategies versus news-driven Polymarket trading?**
   - Tie the budget to signal half-life, competition, liquidity, and expected edge—not to a universal “low latency” target.

5. **How did you reduce the news-to-order critical path?**
   - Streaming ingestion, early dedup/classification, metadata filters before vector retrieval, parallel retrieval/model calls, timeouts, cached event context, price recheck, and deterministic risk checks.

6. **How did you stop a slow AI response from trading on stale information?**
   - Deadline carried through the request, model-output timestamp, current-price revalidation, minimum edge buffer after costs, and discard rather than late execution.

7. **How did you profile high-percentile latency spikes?**
   - Trace sampling, queue depth, GC/runtime pauses, connection reuse, DNS/TLS, rate limits, cold starts, database locks, and external API variance.

8. **What performance optimization had the largest impact, and how did you verify it?**
   - Give before/after numbers and describe the benchmark or production trace.

### P1 follow-ups

- Why might p99 matter more than p50 for execution correctness?
- How did you distinguish network latency from exchange matching-engine latency?
- Did NATS add unacceptable latency? What was the benefit of keeping it in or bypassing it?
- Which path was synchronous and which work was removed from the critical path?
- How did batching improve throughput while hurting latency?
- How would colocation change the architecture, and why was it unnecessary or necessary?
- How did you detect and prevent head-of-line blocking?
- What did you do when an LLM provider exceeded the time budget?

## 6. News indexing, RAG, and event matching

### P0 questions

1. **How did a breaking-news item enter the system?**
   - Source connector, timestamp, raw immutable record, parsing, normalization, language handling, deduplication, enrichment, and indexing.

2. **How did you deduplicate the same story syndicated by many publishers?**
   - Canonical URLs, content hashes, near-duplicate similarity, named entities, time windows, source lineage, and retaining independent corroboration rather than collapsing all evidence blindly.

3. **How did RAG find the relevant Polymarket event?**
   - Hybrid retrieval: lexical/BM25, embeddings, metadata filters, entity/event links, dates, geography, and reranking.

4. **Why is plain vector similarity insufficient?**
   - Negation, time, entity ambiguity, resolution wording, related-but-not-tradable stories, and semantically similar markets with different expiry or conditions.

5. **How did you represent events and markets?**
   - Event graph or structured record containing entities, aliases, timeframe, jurisdiction, outcome conditions, source evidence, linked markets, and resolution rules.

6. **How did you evaluate retrieval quality?**
   - Labeled news→market pairs, Recall@K/MRR or ranking metrics, false-positive cost, time-sliced evaluation, and a “no relevant market” class.

7. **How did you avoid indexing information that was published later but backdated earlier?**
   - Preserve first-seen/ingestion time separately from article timestamp and use only information available as of the simulated decision time.

8. **What happens when news maps to multiple correlated markets?**
   - Produce candidates with confidence, reason over shared event dependencies, apply portfolio-level exposure limits, and avoid independently counting the same evidence.

9. **How did the system decide that a news item was not tradable?**
   - Retrieval confidence, evidence quality, ambiguity, already-priced-in move, insufficient liquidity, weak edge, or expired/unclear resolution.

10. **How did you make retrieval and evidence auditable?**
    - Store source IDs, passages, timestamps, retrieval scores, prompt/model/version, market snapshot, and the final decision trace.

### P1 follow-ups

- Which news sources were used, and how did you score their reliability?
- How did you handle paywalls, updates, retractions, and conflicting reports?
- How did you choose chunk size and embedding model?
- How did you refresh embeddings after market metadata changed?
- How did you prevent an article from causing repeated trades?
- How did you handle multilingual news and entity aliases?
- Would a knowledge graph outperform vector search here? Why use both or not?
- What information belongs in embeddings versus structured filters?

## 7. Multi-LLM ensemble and probability estimation

### P0 questions

1. **What did each LLM receive and return?**
   - Structured evidence, exact resolution question, cutoff time, optional base-rate context, and a schema containing probability, uncertainty, rationale, evidence references, and abstention.

2. **Did the model see the current market price?**
   - Prepare a deliberate answer. Showing it can anchor the estimate; hiding it loses useful crowd information. One defensible design is independent probability first, then a separate critique that may compare against market evidence.

3. **How were multiple model estimates combined?**
   - Mean/median is only a baseline. Discuss historical calibration, model quality weights, correlated errors, outlier handling, abstentions, and confidence-aware aggregation.

4. **Why would several LLMs be better than one?**
   - Diversity only helps if errors are not perfectly correlated. Different providers or prompts are not automatically independent.

5. **How did you measure probability quality?**
   - Brier score, log loss, reliability diagrams/calibration curves, sharpness, accuracy by confidence bucket, and performance versus the market baseline.

6. **How did you calibrate model outputs?**
   - Time-split calibration such as isotonic/Platt/beta calibration where appropriate, with enough historical observations and no future leakage.

7. **How did you reduce hallucination and prompt injection risk from news content?**
   - Treat retrieved content as untrusted data, strict structured output, evidence citation/entailment checks, tool allowlists, no direct execution authority, and deterministic post-model validation.

8. **How did you keep the experiment reproducible when external models change?**
   - Persist provider/model/version, parameters, prompt template, retrieved context, response, timestamps, and cost; maintain frozen evaluation sets.

9. **When should the model abstain?**
   - Missing evidence, ambiguous resolution, weak retrieval, conflicting credible sources, out-of-distribution events, or probability uncertainty too wide to clear costs.

10. **What did the ensemble add beyond simply trusting the market price?**
    - Frame the market price as a strong baseline. The system must demonstrate incremental, calibrated information after fees and selection bias.

### P1 follow-ups

- How did you prevent one confident but wrong model from dominating?
- How did you quantify model disagreement and use it in sizing?
- Did chain-of-thought improve forecasts, and how did you evaluate without relying on hidden reasoning?
- How did token cost affect the number of models and context length?
- Could smaller specialized models beat frontier LLMs on latency/cost?
- How would you train a ranking or probability model from the accumulated decisions?
- How did you separate source credibility from event probability?
- How did you guard against market-manipulation text or malicious webpages entering the context?

## 8. Expected value, signal generation, and risk

### P0 questions

1. **How did a probability estimate become a trade signal?**
   - For a binary share priced at `p` with estimated probability `q`, start with the probability-price divergence, then include fees, spread, slippage, fill probability, uncertainty, and capital cost.

2. **What minimum edge was required before trading?**
   - It should exceed all modeled costs plus a margin for model and execution error. Explain how the threshold varies with liquidity, confidence, and signal half-life.

3. **How did you size positions?**
   - Discuss fixed risk caps, fractional Kelly as an optional input, uncertainty discount, liquidity/capacity, event correlation, concentration, and max loss—not just “higher confidence means larger.”

4. **How did you manage correlated Polymarket positions?**
   - Group exposure by real-world event/entity and scenario; one news item can create apparently different but economically identical bets.

5. **How were take-profit and stop-loss thresholds chosen?**
   - Expected edge decay, updated probability, price movement, time to resolution, liquidity, and new evidence. Distinguish price-based exits from thesis invalidation.

6. **What hard risk controls existed outside the strategy?**
   - Per-order/per-market/per-event/portfolio caps, daily loss limit, stale-data block, max slippage, rate limit, kill switch, allowed markets, and credential-level restrictions.

7. **How did you avoid trading after the edge was already priced in?**
   - Current-price recheck immediately before execution, end-to-end deadline, minimum residual edge, and canceling stale intents.

8. **How did you evaluate whether the AI signal added value?**
   - Compare against no-trade, market probability, simple keyword/rule baselines, single-model, and ensemble; use strictly time-ordered out-of-sample evaluation.

9. **What is the worst realistic failure scenario?**
   - Prepare one scenario combining false news/model overconfidence, duplicate execution, thin liquidity, and correlation; show layered controls.

10. **Why not let the LLM directly call the order tool?**
    - The LLM proposes a typed intent. A deterministic policy/risk layer and execution state machine retain authority.

### P1 follow-ups

- What is the exact expected-PnL formula after fees and slippage?
- How did you estimate fill probability for passive orders?
- Why can a high expected value trade still be rejected?
- Did you use Kelly sizing? What happens when `q` is miscalibrated?
- How did you limit tail risk around correlated or mutually exclusive outcomes?
- How did resolution/dispute risk enter the valuation?
- How did you prevent repeated news updates from pyramiding exposure?
- When would the system exit despite the estimated probability remaining above market price?

## 9. Backtesting and research rigor

### P0 questions

1. **How did you prevent look-ahead bias?**
   - Event-time/as-of joins, first-seen news time, lagged features, historical constituent universe, time-ordered model fitting, and no future-filled missing data.

2. **How did you model fills realistically?**
   - Bid/ask and depth, limit-order uncertainty, partial fills, queue position limitations, latency, fees, slippage, timeout, and participation caps.

3. **Why is touching the limit price not proof that a backtest order filled?**
   - Queue priority and traded volume ahead of the order are unknown; explain conservative fill assumptions or sensitivity bounds.

4. **How did you separate train, validation, and test periods?**
   - Walk-forward or expanding windows, purging/embargo if labels overlap, untouched final period, and no repeated tuning on the test set.

5. **How did you control multiple-testing and strategy-selection bias?**
   - Count experiments, avoid cherry-picking, use simple baselines, report sensitivity, prefer stability across regimes, and apply statistical corrections where useful.

6. **What caused live/paper results to diverge from backtest?**
   - Prepare an actual example involving fees, fill assumptions, latency, data quality, parameter drift, or regime change.

7. **Why report geometric return, drawdown, and equity-curve R²? What do they miss?**
   - Discuss path dependence, volatility, tail loss, time underwater, turnover, capacity, and the danger of smooth but overfit returns.

8. **How did leverage change the strategy’s risk?**
   - Financing, liquidation/margin mechanics, nonlinear drawdown, volatility clustering, and why multiplying an unlevered backtest is insufficient.

9. **How did you validate market-data quality before trusting results?**
   - Completeness, sequence gaps, duplicates, timestamp monotonicity, outliers, cross-source reconciliation, and known outage windows.

10. **What result made you reject or materially revise a strategy?**
    - This is often more convincing than the best PnL. Prepare a case where realism invalidated an attractive result.

### P1 follow-ups

- How did funding and fees enter the result?
- How did you model the 2.5% top-of-book capacity limit?
- Why use a BNB taker proxy, and what bias can it introduce?
- What was the longest underwater period?
- How sensitive was performance to fee, latency, and slippage assumptions?
- How did you deal with regime changes?
- Did feature selection or normalization leak future distribution information?
- How did you make a research run deterministic and reproducible?
- How did you compare position-level netting with signal-level aggregation?
- Why did the strategy not meet a higher target return, and what did that teach you?

## 10. Monitoring, incidents, and security

### P0 questions

1. **What did the operational dashboard show?**
   - Feed health, consumer lag, signal count, order-state transitions, rejects, fills, slippage, exposure, PnL, reconciliation drift, service health, and model/API latency/cost.

2. **How did you trace one trade across services?**
   - Correlation ID from evidence/news or market event through signal, risk decision, order intent, exchange acknowledgement, fill, and PnL.

3. **What alerts woke someone up? What alerts could wait?**
   - Prioritize uncontrolled exposure, position drift, stale feeds while trading, repeated rejects, credential failure, and kill-switch failure.

4. **Describe the most serious incident or near miss.**
   - Detection, impact, immediate containment, root cause, contributing system factors, permanent fix, and verification.

5. **How were API keys and wallet credentials protected?**
   - Encryption/KMS or secret manager, no log exposure, least privilege, withdrawal disabled, rotation, environment separation, and audit trails.

6. **How did you deploy changes safely?**
   - Tests, schema compatibility, shadow/paper mode, canary strategy/account, feature flags, rollback, and post-deploy reconciliation.

7. **What happens if monitoring is down?**
   - Safety must not depend only on dashboards. Local hard risk limits and fail-closed behavior continue to operate.

### P1 follow-ups

- How did OpenTelemetry, Sentry, metrics, logs, and traces divide responsibilities?
- Which SLOs mattered for research APIs versus execution?
- How did you avoid leaking strategy or account data into observability vendors?
- How did you distinguish an exchange outage from an internal outage?
- What chaos scenarios did you test?
- How was disaster recovery tested rather than merely documented?

## 11. MCP and agent access

### P0 questions

1. **Why expose market analysis through MCP?**
   - Standardized tool discovery and typed calls for AI clients; separate market data/context tools from mutation/execution tools.

2. **Which MCP capabilities were resources, tools, or prompts?**
   - Prepare concrete examples such as market/event lookup, order-book snapshot, research result, strategy run, and proposed order intent.

3. **How did you prevent an AI agent from abusing trading tools?**
   - Read-only by default, explicit scopes, deterministic validation, amount/market caps, confirmation for sensitive actions, audit log, and credential isolation.

4. **How were long-running jobs represented?**
   - Job ID/status/result or streaming progress; timeout and cancellation; idempotent retry.

5. **Why use the official TypeScript MCP SDK rather than inventing a protocol?**
   - Interoperability and lifecycle/tool/schema support; explain where the domain service remains protocol-independent.

6. **How did MCP fit with the internal APIs and event bus?**
   - MCP is an adapter at the boundary, not the core business architecture. Internal services remain callable and testable without an LLM client.

### P1 follow-ups

- How was authentication handled for local versus remote MCP clients?
- Could a prompt injection invoke a destructive tool?
- How did you validate JSON Schema inputs and outputs?
- How did you version tools without breaking clients?
- How would you expose streaming prices without abusing a request/response tool protocol?
- What should never be exposed through MCP?

## 12. Bitlake ownership and behavioral questions

### P0 questions

1. **What was the highest-leverage decision you made as a founding engineer?**
2. **Tell me about a disagreement with a founder, quant, or product stakeholder.**
3. **Tell me about a system you simplified rather than expanded.**
4. **Tell me about a technical decision that turned out to be wrong.**
5. **Describe a production incident for which you took responsibility.**
6. **How did you prioritize research velocity against execution safety?**
7. **How did you communicate uncertainty in backtest results to non-technical stakeholders?**
8. **What did you do when a profitable-looking strategy failed more realistic validation?**
9. **How did you work when requirements were incomplete and the team was small?**
10. **What part of the architecture would not survive 10x scale, and how would you migrate it?**
11. **Why are you looking for a new role if you were a founding engineer?**
12. **What evidence shows you can work effectively on a larger team after owning an early-stage system?**

For each behavioral answer, prepare STAR in no more than two minutes and include your individual action—not only what “we” did.

## 13. CrossCopy deep-dive

### P0 questions

1. **Why Iroh/QUIC, and what abstraction prevents CrossCopy from being permanently locked to Iroh?**
2. **How are device identity, user identity, trust level, session, and transport separated?**
3. **How does direct connection, LAN discovery, NAT traversal, and relay fallback work?**
4. **How does CrossCopy choose a transport for control messages versus large payloads?**
5. **How does LocalSend compatibility coexist with CrossCopy’s richer identity and P2P protocol?**
6. **How do you transfer large files reliably, resume interruptions, verify integrity, and control memory use?**
7. **How do clipboard loops, duplicate events, HTML/RTF/images, and sensitive clipboard content work?**
8. **How does zero-port SSH work without exposing a listening port or private key to the caller?**
9. **Why is `crosscopyd` the canonical local policy-enforcement point?**
10. **Why use gRPC over UDS/Named Pipe locally, with default TCP disabled?**
11. **What is the Node Agent Service Registry, and why are File/Clipboard/CrossTunnel/CrossFlow services outside Device Fabric?**
12. **How does CrossFlow capture, suppress, transmit, and replay input across macOS, Windows, X11, and Wayland?**
13. **What security properties do short-lived operation grants provide? How are they revoked?**
14. **Which layers are open source and which remain commercial, and why does that boundary encourage adoption?**
15. **What is implemented today versus the long-term zero-trust/remote-desktop/extended-display roadmap?**

### Likely hostile follow-ups

- Why not Tailscale plus `scp`, LocalSend, Synergy/Deskflow, or AnyDesk?
- What happens when both peers are behind difficult NATs and relay is unavailable?
- How do you stop a compromised device from impersonating another device?
- How are device keys generated, stored, rotated, and revoked?
- What metadata can the relay observe?
- How do you avoid granting an AI agent unrestricted shell access?
- Why a 37-crate Rust workspace—is that modularity or unnecessary fragmentation?
- How do you test real networking conditions and cross-platform behavior rather than only localhost?
- What does Wayland make impossible without compositor/portal cooperation?
- How do multi-monitor coordinates, DPI scaling, and edge transitions work in CrossFlow?

## 14. Kunkun deep-dive

### P0 questions

1. **Why move from Tauri to Electron for Kunkun?**
2. **What problem does `kkrpc` solve that normal IPC or tRPC does not?**
3. **How does typed bidirectional RPC work across renderer, main, worker, utility process, stdio, and WebSocket transports?**
4. **How are UI plugins, headless plugins, services, commands, and shared plugin cores modeled?**
5. **Why support multiple plugin runtimes instead of one Node process?**
6. **What is the threat model for third-party plugins?**
7. **How does the permission broker enforce filesystem, network, process, credential, and UI capabilities?**
8. **How are plugin dependencies and version conflicts resolved?**
9. **How do MCP, ACP, Skills, and native plugin commands fit into one tool registry?**
10. **How does a local AI agent invoke a plugin command safely and receive structured output?**
11. **How are application state, credentials, and per-extension data isolated and protected?**
12. **How does the Rust/N-API file indexer handle incremental updates, cancellation, and large filesystems?**
13. **How do OAuth-connected accounts differ from MCP servers and ordinary data settings?**
14. **How do stdio and Streamable HTTP MCP transports differ operationally?**
15. **How would CrossCopy and Kunkun integrate without merging their responsibilities?**
    - CrossCopy owns device identity/trust/connectivity/data movement; Kunkun owns plugins/AI/automation; integration occurs through a controlled Connect API/bridge.

### Likely hostile follow-ups

- Electron has a reputation for high memory use. Why is it still the right choice?
- Can a malicious plugin escape a Worker/iframe or exploit an overpowered Node service?
- How are permission changes surfaced to the user without consent fatigue?
- What happens when a plugin crashes, hangs, or leaks memory?
- How do you prevent RPC deadlocks, message cycles, and orphaned requests?
- How do you maintain type compatibility when host and plugin versions differ?
- Why build another plugin platform when VS Code, Raycast, or MCP already exists?
- How does BYOK avoid leaking credentials to plugins or model providers?
- How do you test the same plugin across UI, headless, and multiple OS environments?

## 15. Cross-project architecture questions

1. **Why are CrossCopy and Kunkun separate projects?**
2. **Where should device discovery end and application-service discovery begin?**
3. **If Kunkun uses CrossCopy to run a remote tool, which system owns authentication, authorization, transport, execution, and audit?**
4. **How would you design end-to-end cancellation and deadlines across Kunkun → CrossCopy → remote agent?**
5. **How do you prevent confused-deputy attacks between plugins, AI agents, and remote devices?**
6. **What common protocol or SDK should be public, and what product implementation remains private?**
7. **How would you make a third-party integration work without installing Kunkun? Without installing the CrossCopy GUI?**
8. **What observability context should propagate across both systems?**
9. **How do direct-first and cloud-assisted operation coexist without making the cloud a hidden single point of failure?**
10. **Which project would you ship first, and what is the narrowest compelling MVP?**

## 16. Resume-credibility and scope checks

These questions often appear when a resume contains several ambitious systems. Answers must be especially concrete.

1. **These projects sound very broad. What is fully working today?**
2. **Show me one feature you personally implemented end to end.**
3. **Which repository, module, test, or production trace best proves the claim?**
4. **How many real users or devices have used it?**
5. **What was designed but not yet production-hardened?**
6. **Which benchmark was measured, on what hardware/network, with what methodology?**
7. **What is the largest limitation you would disclose to a new teammate?**
8. **If the project is private, what non-confidential architecture or debugging detail can you explain deeply?**
9. **Why are there so many technologies—what would you remove?**
10. **Which trade-off did you make because you were a small team rather than a large company?**

Avoid answers that are only lists of components. A credible answer includes one boundary, one data flow, one failure mode, and one verified result.

## 17. Twelve-question mock interview

If time is limited, rehearse these first:

1. Tell me about your role and impact at Bitlake.
2. Walk me through PolyQuant from news arrival to a filled and reconciled Polymarket order.
3. How did you prevent duplicate orders and recover from an unknown submission outcome?
4. How did you measure and reduce end-to-end latency, and what were the p50/p95/p99 values?
5. How did RAG map a news article to the correct event without look-ahead leakage?
6. How did you calibrate and combine multiple LLM probability estimates?
7. How did probability-price divergence become a position after costs, uncertainty, liquidity, and portfolio risk?
8. Describe a backtest result that became worse after you made execution assumptions realistic.
9. Describe the most serious failure or near miss and the permanent fix.
10. Explain CrossCopy’s identity/session/transport/service architecture and one difficult cross-platform issue.
11. Explain Kunkun’s runtime isolation, permission broker, and typed RPC architecture.
12. What is truly implemented, what remains architecture, and what would you ship next?

## 18. Final answer-quality checklist

Before interviewing, confirm that you can do all of the following without notes:

- Draw the PolyQuant data and execution path in under two minutes.
- State exact latency, scale, and result numbers with the correct measurement boundary.
- Explain one Binance and one Polymarket execution race condition.
- Derive the basic binary-market expected-value calculation on a whiteboard.
- Explain why a model can be accurate but poorly calibrated.
- Explain one data-leakage bug and one unrealistic-fill bug.
- Describe a real incident, not only hypothetical failure handling.
- Name one design choice you regret in each major project.
- Separate your personal work from team output.
- Separate shipped, paper-traded, backtested, and designed functionality.
- Give a simple reason for every major technology choice and name the main alternative rejected.
- Finish each project pitch with impact or evidence rather than a list of technologies.
