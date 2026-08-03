#import "@preview/simple-technical-resume:0.1.1": *
#import "shared/common.typ": resume-style, education-full, language-skills, kunkun-positioning, crosscopy-positioning

#show: resume-style

#custom-title("Summary")[
  Software engineer and systems architect building AI platforms, cross-device infrastructure, and real-time trading systems. Delivers end to end across product design, distributed services, native desktop software, quantitative research, and cloud operations.
]

#custom-title("Experience")[
  #work-heading(
    "Founding Engineer & Architect",
    "Bitlake (Quantitative Trading Startup)",
    "Shenzhen, China",
    datetime(year: 2024, month: 1, day: 1),
    "Present",
  )[
    - Owned architecture and delivery of Bitlake's multi-exchange trading platform, from exchange integration and quantitative research through risk-gated execution, operator tooling, and monitored cloud deployments.
    - Built *PolyQuant*, Bitlake's Binance and Polymarket platform, around a consistent market model shared by real-time ingestion, historical replay, research, and automated execution.
    - Moved strategies from walk-forward research into execution with explicit fee, funding, slippage, liquidity, and fill assumptions; preserved shared semantics across backtest, paper, and live paths through idempotent order handling, partial-fill support, reconciliation, and hard risk limits.
    - Architected a news-to-trade workflow that indexes breaking news, retrieves candidate prediction markets through *RAG*, combines probability estimates from multiple *LLMs*, and turns model-price divergence into trade intents only after deterministic freshness, cost, and risk checks.
    - Exposed market evidence, research, and execution operations as typed *MCP* tools while operator dashboards and end-to-end telemetry kept humans in control of automated trading.
  ]

  #work-heading(
    "Teaching Assistant",
    "University of Toronto",
    "Toronto, ON",
    datetime(year: 2022, month: 9, day: 1),
    datetime(year: 2023, month: 4, day: 1),
  )[
    - Taught Software Design, Systems Programming, and Programming on the Web, covering software architecture, systems concepts, and full-stack development.
  ]

  #work-heading(
    "Product Manager & Software Engineer",
    "Inossem Canada Inc.",
    "Toronto, ON",
    datetime(year: 2021, month: 12, day: 1),
    datetime(year: 2022, month: 7, day: 1),
  )[
    - Led a warehouse-management product from client workflow discovery through frontend delivery and backend integration, translating operational requirements into product decisions while coordinating designers, engineers, and client stakeholders.
  ]

  #work-heading(
    "Software Engineer",
    "Intel Corporation",
    "Toronto, ON",
    datetime(year: 2020, month: 5, day: 1),
    datetime(year: 2021, month: 4, day: 1),
  )[
    - Evaluated and optimized *Intel Quartus* quality of results across generated-design Fmax, compiler memory use, and compile time using representative FPGA workloads and automated regressions.
    - Built pre/post-change analysis that surfaced anomalous designs and gave compiler engineers reproducible cases for root-cause investigation and fix verification.
  ]
]

#pagebreak()
#custom-title("Selected Projects")[
  *#link("https://github.com/CrossCopy/CrossCopy")[CrossCopy]* -- Cross-platform Device Collaboration Platform
  - #crosscopy-positioning
  - Developed cross-platform data and clipboard synchronization, secure file transfer and remote access, and *CrossFlow* keyboard and mouse sharing between desktop systems.
  - Designed a unified device identity, trust, authorization, and session model with daemon-enforced service access, using direct LAN/P2P links first and relay fallback when direct connectivity is unavailable.
  - Implemented CrossFlow with OS-native input capture, permission handling, remote replay, and multi-display mapping across macOS and Windows; validated connection, transfer, and recovery behavior through real-network end-to-end tests.

  *#link("https://github.com/HuakunShen/kunkun")[Kunkun]* -- AI Workflow and Plugin Platform
  - #kunkun-positioning
  - Designed a permissioned plugin system with UI and headless runtimes where agents invoke native tools and plugins, while plugins compose models, agents, and reusable workflows through a unified capability layer spanning *MCP, ACP,* and *Skills*.
  - Created *kkrpc*, an original type-safe bidirectional RPC system connecting isolated processes and external runtimes with consistent cancellation, lifecycle, and error propagation.
]

#custom-title("Education & Publications")[
  #education-full
]

#custom-title("Skills")[
  #skills()[
    - #language-skills
    - *AI & Systems:* AI agents, RAG, MCP/ACP, plugin systems, distributed and event-driven systems
    - *Applications & Infrastructure:* React/Next.js, SvelteKit, Electron, Node.js/Bun, PostgreSQL, NATS, AWS, Docker, Terraform, Pulumi, OpenTelemetry
  ]
]
