#import "@preview/simple-technical-resume:0.1.1": *
#import "../shared/common.typ": resume-style, education-compact, language-skills, kunkun-positioning, crosscopy-positioning, project-title, kunkun-repo, crosscopy-repo

#show: resume-style

#custom-title("Experience")[
  #work-heading(
    "Founding Engineer",
    "Bitlake (Quantitative Trading Startup)",
    "Shenzhen, China",
    datetime(year: 2024, month: 1, day: 1),
    "Present",
  )[
    - Sole platform engineer at a small quantitative trading startup, owning the Binance and Polymarket system end to end: real-time data, backend microservices, risk, execution, observability, and repeatable AWS deployments.
    - Built *PolyQuant's* real-time data plane around event-driven ingestion, versioned cross-language contracts, and replayable history, giving research and execution one market model over *140K+ indexed events* and *125 GB* of order-book history.
    - Built an order-book reconstructor that replays incremental updates onto periodic snapshots and matches exchange-recorded best bid and ask *over 99.8%* of the time, after tracing the residual error to updates sharing a server timestamp that must be applied as one atomic batch.
    - Worked with the strategy researchers to take their models live behind idempotent order placement keyed on a client-generated id, a write-ahead rule that persists the order record before the venue call so no fill can arrive without a matching row, and watermark-based backfill that replays missed events on restart.
  ]

  #work-heading(
    "Software Engineer Intern",
    "Intel Corporation",
    "Toronto, ON",
    datetime(year: 2020, month: 5, day: 1),
    datetime(year: 2021, month: 4, day: 1),
  )[
    - Compiled a benchmark suite of FPGA designs against every nightly *Intel Quartus* build, tracking generated-design Fmax, memory use, and compile time, and built the automation that traced regressions back to the responsible compiler changes.
  ]
]

#custom-title("Projects")[
  #project-title("CrossCopy", "Cross-platform Device Collaboration Platform", repo: crosscopy-repo)
  - #crosscopy-positioning
  - Designed the Rust/QUIC device fabric around identity, trust, authorization, sessions, and daemon-enforced services, ranking connection candidates by provenance so verified direct paths are tried first and relays last.
  - Separated cross-device data sync, secure file transfer, remote access, and shared keyboard and mouse control from transport selection; validated connection and recovery behavior with real-network end-to-end tests.

  #project-title("Kunkun", "Permissioned Agent and Plugin Platform", repo: kunkun-repo)
  - #kunkun-positioning
  - Designed a permissioned capability layer spanning native tools, plugins, MCP servers, and ACP agents across desktop and headless runtimes; created *kkrpc* to connect isolated processes and external runtimes with end-to-end type safety.
]

#custom-title("Education")[
  #education-compact
]

#custom-title("Skills")[
  #skills()[
    - #language-skills
    - *Distributed Systems:* P2P/QUIC, gRPC, NATS, PostgreSQL, SQLite/libSQL, event-driven architecture
    - *Platform & Reliability:* AWS, Docker, Terraform, Pulumi, OpenTelemetry, Grafana, performance engineering
  ]
]
