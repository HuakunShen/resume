#import "@preview/simple-technical-resume:0.1.1": *

#let name = "Huakun Shen"
#let email = "huakun.shen@huakunshen.com"
#let github = "HuakunShen"
#let linkedin = "huakun-shen"
#let personal-site = "huakunshen.com"

#let language-skills = [*Languages:* TypeScript/JavaScript, Python, Rust, SQL, Go]

#let kunkun-repo = "github.com/kunkunsh/kunkun"

// CrossCopy is still private; a private repo renders as a 404 for anyone who
// clicks it. Flip this to `true` on the day it goes public and all variants
// pick up the link.
#let crosscopy-public = false
#let crosscopy-repo = if crosscopy-public { "github.com/CrossCopy/CrossCopy" } else { none }

// Project title line. `repo` is rendered as visible text, not just an anchor,
// so the URL survives printing and ATS text extraction. Omit it for
// closed-source projects rather than linking a private repository.
#let project-title(name, tagline, repo: none) = {
  if repo == none {
    [*#name* -- #tagline]
  } else {
    [*#link("https://" + repo)[#name]* -- #tagline #h(1fr) #link("https://" + repo)[#repo]]
  }
}

#let kunkun-positioning = [
  Evolved Kunkun, an open-source app launcher with 1.3K+ GitHub stars, into an AI workflow and plugin platform for desktop and headless automation.
]

#let crosscopy-positioning = [
  Built a cross-platform device collaboration system spanning Windows, macOS, Linux, iOS, Android, and HarmonyOS, designed to make computers, phones, and servers work as one secure environment.
]

#let resume-style = resume.with(
  top-margin: 0.4in,
  personal-info-font-size: 9.2pt,
  author-position: center,
  personal-info-position: center,
  author-name: name,
  email: email,
  website: personal-site,
  linkedin-user-id: linkedin,
  github-username: github,
)

#let education-full = [
  #education-heading(
    "University of Toronto", "Toronto, ON",
    "Master of Science", "Computer Science",
    datetime(year: 2022, month: 9, day: 1),
    datetime(year: 2023, month: 11, day: 1),
  )[
    - *WACV 2025:* "Assessing Visually-Continuous Corruption Robustness of Neural Networks Relative to Human Performance" (co-author)
    - *ICSE 2022:* "If a Human Can See It, So Should Your System: Reliability Requirements for Machine Vision Components" (co-author)
  ]

  #education-heading(
    "University of Toronto", "Toronto, ON",
    "Honours Bachelor of Science", "Computer Science and Statistics",
    datetime(year: 2017, month: 9, day: 1),
    datetime(year: 2022, month: 6, day: 1),
  )[]
]

#let education-compact = [
  #education-heading(
    "University of Toronto", "Toronto, ON",
    "M.Sc.", "Computer Science",
    datetime(year: 2022, month: 9, day: 1),
    datetime(year: 2023, month: 11, day: 1),
  )[
    - Publications at *WACV 2025* (neural-network robustness) and *ICSE 2022* (machine-vision reliability)
  ]
  #education-heading(
    "University of Toronto", "Toronto, ON",
    "Hon. B.Sc.", "Computer Science and Statistics",
    datetime(year: 2017, month: 9, day: 1),
    datetime(year: 2022, month: 6, day: 1),
  )[]
]
