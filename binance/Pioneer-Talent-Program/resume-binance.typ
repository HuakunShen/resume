#import "@preview/simple-technical-resume:0.1.1": *

#let name = "Huakun Shen"
#let email = "huakun.shen@huakunshen.com"
#let github = "HuakunShen"
#let linkedin = "huakun-shen"
#let personal-site = "huakunshen.com"

#show: resume.with(
  top-margin: 0.45in,
  personal-info-font-size: 9.2pt,
  author-position: center,
  personal-info-position: center,
  author-name: name,
  email: email,
  website: personal-site,
  linkedin-user-id: linkedin,
  github-username: github
)

#custom-title("Education")[
  #education-heading(
    "University of Toronto", "Toronto, ON",
    "Honours Bachelor of Science in Computer Science and Statistics", "",
    datetime(year: 2017, month: 9, day: 1),
    datetime(year: 2022, month: 6, day: 1)
  )[]
  
  #education-heading(
    "University of Toronto", "Toronto, ON",
    "Master of Science in Computer Science", "",
    datetime(year: 2022, month: 9, day: 1),
    datetime(year: 2023, month: 11, day: 1)
  )[
    - *Published Papers:* WACV 2025 (Neural Network Robustness), ICSE 2022 (Machine Vision Reliability Requirements)
    - *Published Paper:* 'If a Human Can See It, So Should Your System: Reliability Requirements for Machine Vision Components', B. C. Hu, L. Marsso, K. Czarnecki, R. Salay, H. Shen, M. Chechik, the 44th International Conference on Software Engineering (ICSE 2022)
  ]
]

#custom-title("Work Experience")[
  #work-heading(
    "Founding Engineer & Architect",
    "Bitlake (Quantitative Trading Startup)",
    "Shenzhen, China",
    datetime(year:2024, month:1, day:1),
    "Present"
  )[
    - Owned the full development lifecycle of an automated cryptocurrency trading platform integrated with *Binance API*, covering frontend, backend, and quantitative infrastructure.
    - Built real-time trading dashboards and strategy consoles using *Next.js/React/TypeScript* to visualize account P&L, risk metrics, and order execution status.
    - Designed distributed microservices architecture using *RabbitMQ* for data transfer, strategy updates, and account synchronization across trading services.
    - Implemented backend infrastructure using *Golang* for market data collection and preprocessing, *TypeScript* API gateway for request handling, integrated with *PostgreSQL*.
    - Developed and backtested trading strategies using *Python*, collaborating with quant researchers to transform algorithms into production-ready tools.
    - Built health monitoring system and managed AWS cloud infrastructure with *Pulumi* and CI/CD pipelines using *GitHub Actions*.
  ]

  #work-heading(
    "Frontend Software Engineer",
    "Inossem Canada Inc.",
    "Toronto, ON",
    datetime(year:2021, month:12, day:1),
    datetime(year:2022, month:7, day:1),
  )[
    - Led frontend development of a warehouse management system using *Vue.js* and *Java Spring Boot* backend, building responsive interfaces and data visualization components with focus on UI/UX and performance optimization.
  ]

  #work-heading(
    "Software Engineer",
    "Intel Corporation",
    "Toronto, ON",
    datetime(year:2020, month:5, day:1),
    datetime(year:2021, month:4, day:1),
  )[
    - Optimized performance-critical compiler infrastructure for Quartus FPGA Design Software, focusing on frequency optimization and runtime reduction, and developed specialized monitoring tools.
  ]
]

#custom-title("Open Source Projects")[
  *Kunkun* -- Cross-platform Extensible App Launcher | #link("https://github.com/kunkunsh/kunkun")[github.com/kunkunsh/kunkun] | *1.2k+ GitHub Stars*
  - Architected and developed a desktop application launcher using *Tauri*, *SvelteKit*, and *TypeScript* with a powerful extension system.
  - Built RPC-based plugin architecture enabling cross-environment communication between frontend, Web Workers, and external processes with multiple transport mechanisms.
  - Implemented extension store with GitHub provenance verification, SQLite-based storage, real-time synchronization, and CLI tooling.
]

#custom-title("Skills")[
  #skills()[
    - *Languages:* TypeScript, JavaScript, Python, Java, Golang, SQL, Rust
    - *Frontend:* React (Hooks, Component Design, State Management), Next.js, Real-time Data Visualization, UI/UX Design, Vue.js, SvelteKit
    - *Backend:* Java + Spring Boot, Node.js, Golang, tRPC, REST APIs, Microservices, Event-Driven (RabbitMQ)
    - *Database & Cloud:* PostgreSQL, MySQL, MongoDB, AWS (Pulumi), Docker, K8S
    - *Quantitative & Trading:* Python (backtesting.py, Streamlit), Binance API, Trading Infrastructure, Strategy Development, Low-Latency Systems, Real-time Data Processing
  ]
]
