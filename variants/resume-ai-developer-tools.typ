#import "@preview/simple-technical-resume:0.1.1": *
#import "../shared/common.typ": resume-style, education-compact, language-skills, kunkun-positioning, crosscopy-positioning, project-title, kunkun-repo, crosscopy-repo

#show: resume-style

#custom-title("Projects")[
  #project-title("Kunkun", "AI Workflow and Plugin Platform", repo: kunkun-repo)
  - #kunkun-positioning
  - Designed a permissioned plugin system with UI and headless runtimes where agents invoke native tools and plugins, while plugins compose models, agents, and reusable workflows through a unified capability layer spanning *MCP, ACP,* and *Skills*.
  - Created *kkrpc*, an original type-safe bidirectional RPC system connecting the desktop UI, plugin hosts, headless processes, and external runtimes with consistent lifecycle, cancellation, and error propagation.

  #project-title("CrossCopy", "Secure Cross-device Collaboration Platform", repo: crosscopy-repo)
  - #crosscopy-positioning
  - Unified cross-device data and clipboard sync, secure file transfer, remote access, and shared keyboard and mouse control behind a common identity, trust, authorization, and session layer, with direct connections preferred and relay fallback when necessary.
  - Released *tauri-plugin-clipboard* from this work -- the Tauri ecosystem's multi-format clipboard plugin, at *121K crates.io downloads*.
]

#custom-title("Experience")[
  #work-heading(
    "Founding Engineer",
    "Bitlake (Quantitative Trading Startup)",
    "Shenzhen, China",
    datetime(year: 2024, month: 1, day: 1),
    "Present",
  )[
    - As the startup's only platform engineer, built the multi-exchange data and execution platform supplying live and historical market context -- *140K+ indexed events* over *125 GB* of history -- plus automated order handling, risk controls, and monitoring; worked with the strategy researchers to take their models into live execution.
    - Architected a news-to-trade workflow that indexes breaking news, retrieves matching Polymarket events with *RAG*, combines probability estimates from multiple *LLMs*, and submits trades only when expected value remains positive after costs and deterministic freshness and risk checks.
    - Exposed market evidence, research, and execution operations as typed *MCP* tools; models proposed trade intents while deterministic risk, order-state, and reconciliation services retained execution authority.
  ]

  #work-heading(
    "Software Engineer Intern",
    "Intel Corporation",
    "Toronto, ON",
    datetime(year: 2020, month: 5, day: 1),
    datetime(year: 2021, month: 4, day: 1),
  )[
    - Built automated *Intel Quartus* regression analysis and used it with compiler engineers to isolate degradations across generated-design Fmax, memory use, and compile time.
  ]
]

#custom-title("Education")[
  #education-compact
]

#custom-title("Skills")[
  #skills()[
    - #language-skills
    - *Agents & Platforms:* LLM orchestration, RAG, MCP/ACP, plugin systems, typed RPC, capability-based permissions
    - *Applications & Runtimes:* Electron, Tauri, SvelteKit, Node.js/Bun, React/Next.js
  ]
]
