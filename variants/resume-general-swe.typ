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
    - Sole engineer building a multi-exchange trading product at a small startup, from operator frontend and backend services through cloud operations, working with the strategy researchers to take their models from backtest into live execution.
    - Built one market model over *140K+ indexed events* and *125 GB* of history, carrying it from live data through realistic backtesting into reliable order handling so strategies behaved the same in simulation and production.
    - Traced a long-standing discrepancy in backtest results to a data-collection bias -- the legacy archive captured only *44% of expected events* and thinned to a single sample in the final five seconds -- and proved it by downsampling current data to the old profile and reproducing the old numbers.
    - Architected an AI-assisted workflow that matches breaking news to prediction markets, combines probability estimates from multiple models, and executes only when model-derived expected value exceeds live prices after costs and passes freshness and risk checks.
  ]

  #work-heading(
    "Software Engineer Intern",
    "Intel Corporation",
    "Toronto, ON",
    datetime(year: 2020, month: 5, day: 1),
    datetime(year: 2021, month: 4, day: 1),
  )[
    - Compiled a benchmark suite of FPGA designs against every nightly *Intel Quartus* build, tracking generated-design Fmax, memory use, and compile time so regressions surfaced the day the change landed, and traced degradations back to the responsible compiler changes with the compiler team.
    - Built the internal tooling that made this continuous rather than manual -- automated compile sweeps, result collection, and pre/post-change comparison -- and extended it to parse a competing vendor's toolchain logs for repeatable cross-vendor comparison.
  ]
]

#custom-title("Projects")[
  #project-title("CrossCopy", "Cross-platform Device Collaboration", repo: crosscopy-repo)
  - #crosscopy-positioning
  - Unified cross-device data and clipboard sync, secure file transfer, remote access, and shared keyboard and mouse control behind one identity, authorization, and session model with direct connections and relay fallback.
  - Released *tauri-plugin-clipboard* from this work -- the Tauri ecosystem's multi-format clipboard plugin, at *121K crates.io downloads*.

  #project-title("Kunkun", "AI Workflow and Plugin Platform", repo: kunkun-repo)
  - #kunkun-positioning
  - Designed a permissioned plugin system where agents invoke native tools and plugins, while plugins compose models, agents, and workflows through *MCP, ACP,* and *Skills*; created *kkrpc* to connect isolated runtimes with end-to-end type safety.
]

#custom-title("Education")[
  #education-compact
]

#custom-title("Skills")[
  #skills()[
    - #language-skills
    - *Applications & Backend:* React/Next.js, SvelteKit, Electron, Node.js/Bun, PostgreSQL
    - *Systems & Infrastructure:* AI agents, distributed systems, P2P networking, AWS, Docker, Terraform, Pulumi, OpenTelemetry
  ]
]
