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
    - Owned a multi-exchange trading product from architecture through cloud operations, aligning real-time data, quantitative research, operator workflows, risk controls, and automated execution.
    - Built one market model for live Binance and Polymarket data and historical replay, then carried it through realistic backtesting and reliable order handling so strategies retained consistent behavior from simulation to execution.
    - Architected an AI-assisted workflow that matches breaking news to prediction markets, combines probability estimates from multiple models, and executes only when model-derived expected value exceeds live prices after costs and passes freshness and risk checks.
  ]

  #work-heading(
    "Product Manager & Software Engineer",
    "Inossem Canada Inc.",
    "Toronto, ON",
    datetime(year: 2021, month: 12, day: 1),
    datetime(year: 2022, month: 7, day: 1),
  )[
    - Led delivery of a warehouse-management product, translating client workflows into requirements and coordinating design, frontend, and backend work through release.
  ]

  #work-heading(
    "Software Engineer",
    "Intel Corporation",
    "Toronto, ON",
    datetime(year: 2020, month: 5, day: 1),
    datetime(year: 2021, month: 4, day: 1),
  )[
    - Evaluated and optimized *Intel Quartus* across generated-design Fmax, memory use, and compile time; automated pre/post-change regression analysis and investigated degradations with compiler engineers.
  ]
]

#custom-title("Projects")[
  *#link("https://github.com/CrossCopy/CrossCopy")[CrossCopy]* -- Cross-platform Device Collaboration
  - #crosscopy-positioning
  - Unified cross-device data and clipboard sync, secure file transfer, remote access, and shared keyboard and mouse control behind one identity, authorization, and session model with direct connections and relay fallback.

  *#link("https://github.com/HuakunShen/kunkun")[Kunkun]* -- AI Workflow and Plugin Platform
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
