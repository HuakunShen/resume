#import "@preview/simple-technical-resume:0.1.1": *
#import "../shared/common.typ": resume-style, education-compact, language-skills, kunkun-positioning, crosscopy-positioning

#show: resume-style

#custom-title("Experience")[
  #work-heading(
    "Founding Engineer & Architect",
    "Bitlake (Quantitative Trading Startup)",
    "Shenzhen, China",
    datetime(year: 2024, month: 1, day: 1),
    "Present",
  )[
    - Owned architecture and operation of the Binance and Polymarket platform spanning real-time data, research, risk, execution, observability, and repeatable AWS deployments.
    - Built *PolyQuant's* real-time data plane around event-driven ingestion, versioned cross-language contracts, and replayable history, giving research and execution a consistent market model.
    - Built idempotent order state machines that handled partial fills and unknown submission outcomes through authoritative reconciliation, with hard risk and freshness controls shared across backtest, paper, and live execution paths.
  ]

  #work-heading(
    "Software Engineer",
    "Intel Corporation",
    "Toronto, ON",
    datetime(year: 2020, month: 5, day: 1),
    datetime(year: 2021, month: 4, day: 1),
  )[
    - Evaluated and optimized *Intel Quartus* across generated-design Fmax, compiler memory use, and compile time; automated regression triage across representative FPGA workloads.
  ]
]

#custom-title("Projects")[
  *#link("https://github.com/CrossCopy/CrossCopy")[CrossCopy]* -- Cross-platform Device Collaboration Platform
  - #crosscopy-positioning
  - Designed the Rust/QUIC device fabric around identity, trust, authorization, sessions, and daemon-enforced services, using direct links first and relay fallback on restrictive networks.
  - Separated cross-device data sync, secure file transfer, remote access, and shared keyboard and mouse control from transport selection; validated connection and recovery behavior with real-network end-to-end tests.

  *#link("https://github.com/HuakunShen/kunkun")[Kunkun]* -- Permissioned Agent and Plugin Platform
  - #kunkun-positioning
  - Designed a permissioned capability layer spanning native tools, plugins, MCP servers, and ACP agents across desktop and headless runtimes; created *kkrpc* to connect isolated processes and external runtimes with end-to-end type safety.
]

#custom-title("Education")[
  #education-compact
]

#custom-title("Skills")[
  #skills()[
    - #language-skills
    - *Distributed Systems:* P2P/QUIC, gRPC, NATS JetStream, PostgreSQL, event-driven architecture
    - *Platform & Reliability:* AWS, Docker, Terraform, Pulumi, OpenTelemetry, Grafana, performance engineering
  ]
]
