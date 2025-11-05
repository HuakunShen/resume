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
    - *Published Paper:* 'Assessing Visually-Continuous Corruption Robustness of Neural Networks Relative to Human Performance', Huakun Shen, Boyue Caroline Hu, Krzysztof Czarnecki, Lina Marsso, Marsha Chechik (WACV 2025)
    - *Published Paper:* 'If a Human Can See It, So Should Your System: Reliability Requirements for Machine Vision Components', B. C. Hu, L. Marsso, K. Czarnecki, R. Salay, H. Shen, M. Chechik, the 44th International Conference on Software Engineering (ICSE 2022)
  ]
]

#custom-title("Work Experience")[
  #work-heading(
    "Full-stack Platform Engineer",
    "Bitlake Trading Systems",
    "Shenzhen, China",
    datetime(year:2024, month:1, day:1),
    "Present"
  )[
    - Responsible for the overall architecture and delivery of an automated cryptocurrency trading platform (Binance), covering Web, server-side, and quantitative infrastructure.
    - Built real-time trading dashboards and strategy consoles using *Next.js/React/Tailwind*, utilizing *lightweight-charts* and WebSocket to display Binance account P&L, risk, and order status.
    - Designed user management and order/risk control workflows, abstracting complex strategy configurations into visual processes, supporting multi-account collaboration and backtesting validation.
    - Built type-safe APIs using *tRPC* and *Hono*, integrating *Drizzle ORM*, *Sentry*, and *OpenTelemetry* to connect real-time data streams and observability.
    - Designed distributed microservices architecture based on *RabbitMQ* event bus, decoupling strategy engines, risk monitoring, and data pipelines.
  ]

  // #work-heading(
  //   "Independent Developer",
  //   "",
  //   "",
  //   datetime(year:2024, month:4, day:1),
  //   "Present"
  // )[
  //   - Working on project *#link("https://docs.kunkun.sh")[Kunkun]*, and *#link("https://crosscopy.io")[CrossCopy]*, two open-source, cross-platform productivity applications.
  //   - Implementing quantitative trading algorithm to trade ETH and USDT using Python.
  // ]

  #work-heading(
    "Teaching Assistant",
    "University of Toronto",
    "Toronto, ON",
    datetime(year:2022, month:9, day:1),
    datetime(year:2023, month:4, day:1),
  )[
    - Tutored 3 Computer Science courses - *Software Design*, *Systems Programming* and *Programming on the Web* at the University of Toronto
    - Course contents include software design, Java, full stack development, Linux, system programming with C.
  ]

  #work-heading(
    "Product Manager, Software Engineer",
    "Inossem Canada Inc.",
    "Toronto, ON",
    datetime(year:2021, month:12, day:1),
    datetime(year:2022, month:7, day:1),
  )[
    - As a product manager, coordinated with designers, engineers and clients to develop corporate websites such as E-commerce on Shopify
    - As a consultant, provided advises for system design, integrating backend (Spring Cloud) and frontend (Vuejs)
    - As a software engineer, I led the development of a web app's frontend written in Vue.js
  ]

  #work-heading(
    "Software Engineer",
    "Intel Corporation",
    "Toronto, ON",
    datetime(year:2020, month:5, day:1),
    datetime(year:2021, month:4, day:1),
  )[
    - Developed and optimized Quartus (FPGA Design Software) software infrastructure, enhancing compiler frequency, minimizing RAM requirements, and cutting down processing time
    - Conducted daily performance evaluations and pre/post-update analysis of the compiler, identifying and addressing performance degradation on frequency, RAM usage, and runtime
    - Collaborated with other engineers to diagnose and resolve performance issues, ensuring high-quality product functionality
    - Created specialized data analysis tools for efficient and continuous monitoring of compiler performance
  ]

  #work-heading(
    "Content Creator",
    "YouTuber",
    "Toronto, ON",
    datetime(year:2019, month:6, day:1),
    "Present"
  )[
    - Running a tech #link("https://www.youtube.com/channel/UC1gJeFbvRcQXDC_C8nKetdA")[YouTube] channel, and achieved 1000+ subscribers and 300,000+ views
    - Make software engineering tutorials and share personal projects
  ]
]

#custom-title("Projects")[
  70+ personal projects listed on my website #link("https://huakunshen.com/projects")[huakunshen.com/projects], and blogs on #link("https://brain.huakunshen.com")[brain.huakunshen.com].
]

#custom-title("Skills")[
  #skills()[
    - *Languages:* TypeScript, JavaScript, Python, Rust, SQL, Golang, WASM, Java
    - *Development:* System Design, React, Next, Vue, Svelte, Nuxt, GraphQL, Browser Extension, Flask, Django, CICD, Desktop Apps, Tauri
    - *Technology:* PyTorch, AWS, GCP, Docker, WebAssembly, GraphQL, LaTeX, Nginx, Kafka, MongoDB, SQL, GitHub Action, Neo4j
    - *Other Skills:* Web Scraping, Penetration Testing, Homelab, 3D Modeling, 3D Printing
  ]
]
