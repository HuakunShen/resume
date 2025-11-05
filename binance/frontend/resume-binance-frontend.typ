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
    - *Published Paper:* 'Assessing Visually-Continuous Corruption Robustness of Neural Networks Relative to Human Performance' (WACV 2025)
    - *Published Paper:* 'If a Human Can See It, So Should Your System: Reliability Requirements for Machine Vision Components' (ICSE 2022)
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
    - Built real-time trading dashboards using *Next.js/React/TypeScript* with *Tailwind CSS*, featuring responsive layouts and optimized rendering for visualizing account P&L, risk metrics, and order execution status.
    - Implemented frontend performance optimizations including code splitting, lazy loading, and efficient state management with real-time WebSocket data streams. Configured build tooling with *Webpack*, *Babel*, and *ESLint*.
    - Designed distributed microservices architecture with backend in *Golang* and *TypeScript*, integrated with *PostgreSQL*, and managed AWS infrastructure with *Pulumi* and CI/CD pipelines using *GitHub Actions*.
  ]

  #work-heading(
    "Frontend Software Engineer",
    "Inossem Canada Inc.",
    "Toronto, ON",
    datetime(year:2021, month:12, day:1),
    datetime(year:2022, month:7, day:1),
  )[
    - Led frontend development of a warehouse management system using *Vue.js*, integrating with *Java Spring Boot* backend via RESTful APIs.
    - Built responsive web interfaces and data visualization components with focus on UI/UX, performance optimization, and browser compatibility.
  ]

  // #work-heading(
  //   "Software Engineer",
  //   "Intel Corporation",
  //   "Toronto, ON",
  //   datetime(year:2020, month:5, day:1),
  //   datetime(year:2021, month:4, day:1),
  // )[
  //   - Optimized performance-critical compiler infrastructure for Quartus FPGA Design Software, focusing on frequency optimization and runtime reduction, and developed specialized monitoring tools.
  // ]
]

#custom-title("Open Source Projects")[
  *Kunkun* -- Cross-platform Extensible App Launcher | #link("https://github.com/kunkunsh/kunkun")[github.com/kunkunsh/kunkun] | *1.2k+ GitHub Stars*
  - Architected and developed a desktop application launcher using *Tauri*, *SvelteKit*, *TypeScript*, and *Tailwind CSS* with a powerful extension system and responsive UI.
  - Built RPC-based plugin architecture enabling cross-environment communication and extension store with GitHub provenance verification, SQLite storage, and CLI tooling.
  
  *kkrpc* -- TypeScript-first RPC Library | #link("https://github.com/kunkunsh/kkrpc")[github.com/kunkunsh/kkrpc]
  - Built production-grade RPC library for cross-environment communication in *Node.js*, *Deno*, *Bun*, browsers, and *Tauri*. Used it to build a custom *React Renderer* with *React Reconciler* API for Kunkun's UI extension system, enabling declarative extension interfaces with full type safety.
  - Bundled with *tsdown* and published to multiple package registries with comprehensive TypeDoc documentation and CI/CD workflows.
]

#custom-title("Skills")[
  #skills()[
    - *Languages:* TypeScript, JavaScript/ES6, HTML5, CSS3, Node.js, Python, Java, Golang
    - *Frontend:* React, Next.js, Vue.js, SvelteKit, Tailwind CSS, Sass, Webpack, Babel, ESLint, Responsive Design, Ant Design
    - *Web Fundamentals:* HTTP/HTTPS Protocol, Web Security, Browser Compatibility, Performance Optimization
    - *Backend & Cloud:* Node.js, Java + Spring Boot, Golang, REST APIs, PostgreSQL, AWS, Docker, CI/CD (GitHub Actions)
  ]
]
