# Rotten Potatoes

![ci](https://github.com/sarancodingg/Assignment-1-6810301032-6810301033/actions/workflows/ci.yml/badge.svg)

Group Assignment 1, 310-2205 Software Engineering, semester 2/2569.

Team: [sarancodingg](https://github.com/sarancodingg) and [Supanut-Aunchanbud](https://github.com/Supanut-Aunchanbud)

## Summary

Rotten Potatoes helps parents choose movies that are suitable for their children.
It shows the rating of each movie and lets parents see only the movies with the rating they choose.
The full vision is in [docs/vision.md](docs/vision.md).

What Iteration 0 has so far:

- 6 user stories with points and an order, on the board below. The customer confirmed all six.
- 3 Lo-Fi storyboards in [docs/lofi](docs/lofi): search, filter and stars.
- 3 feature files, each with a happy and a sad path, that run in CI on plain Java classes:
  [filter](src/test/resources/features/movie_filter.feature),
  [sort](src/test/resources/features/movie_sort.feature) and
  [search](src/test/resources/features/movie_search.feature).

There is no web page yet. The stars, category and import stories have not been started.

## Board

[Rotten Potatoes board](https://github.com/users/sarancodingg/projects/2/views/1)

## Velocity

| Iteration | Points accepted by the customer |
|---|---|
| Iteration 0 | 0 |

Velocity counts only the stories that the customer has accepted, so it is 0 until the customer reviews our work.

## Risks

Last updated: 2026-12-23

| # | Risk | Likelihood | Impact | Mitigation | Owner |
|---|---|---|---|---|---|
| 1 | The customer confirmed the stories but has not tried the working features, so they may still not fit | High | High | Show the customer the working features and record what they accept | Supanut-Aunchanbud |
| 2 | Midterm exams on 13-14 January leave too little time | High | Medium | Finish the top two stories first: filter and stars | sarancodingg |
| 3 | We rely on AI too much and cannot explain our own code | Medium | High | Write the code and tests ourselves, then explain them to each other | both |

## วิธี build

How to build. Requires JDK 25 (check with `java -version`).

```bash
./mvnw -B verify      # macOS / Linux
mvnw.cmd -B verify    # Windows
```

## AI use

We used Claude Code to explain steps, word and translate documents, draft the search feature file and
add the arrows to our storyboards. We wrote the step definitions ourselves.
Every use is recorded in [docs/AI_LOG.md](docs/AI_LOG.md).

## ที่มาของเครื่องมือ

Where the tools come from. ทุกรายการดาวน์โหลดจากผู้พัฒนาโดยตรงผ่าน HTTPS (checked 6 Nov 2026).

| เครื่องมือ (tool) | ผู้ดูแล (maintainer) | แหล่ง (source) |
|---|---|---|
| JDK 25 Eclipse Temurin | Eclipse Adoptium | adoptium.net; Windows `winget install EclipseAdoptium.Temurin.25.JDK`; macOS `brew install --cask temurin@25` |
| Git | Git project, Git for Windows | git-scm.com (macOS: Xcode Command Line Tools) |
| IntelliJ IDEA (free, unified since 2025.3) | JetBrains | jetbrains.com/idea |
| Apache Maven 3.9.11 | Apache Software Foundation | `mvnw` downloads it from repo.maven.apache.org and checks the SHA-256 pinned in `.mvn/wrapper/maven-wrapper.properties` |
| Spring Boot 4.1.2, JUnit 6.0.3, AssertJ 3.27.7, Mockito 5.23.0, JaCoCo 0.8.14, maven-checkstyle-plugin 3.6.0 | Spring team (Broadcom), JUnit, AssertJ, Mockito, EclEmma, Apache Maven, Checkstyle | Maven Central, versions from the Spring Boot BOM (`./mvnw dependency:tree`) |
| GitHub Actions `actions/checkout@v7`, `actions/setup-java@v6`, `actions/upload-artifact@v7` | GitHub | github.com/actions |
| Dev container `mcr.microsoft.com/devcontainers/java:25`; VS Code extensions Extension Pack for Java (Microsoft), Spring Boot Tools (VMware), Cucumber (Cucumber) | Microsoft, VMware, Cucumber | mcr.microsoft.com, marketplace.visualstudio.com |

ถ้าเพิ่ม dependency ใหม่ ให้ตรวจผู้ดูแลและแหล่งแบบเดียวกัน แล้วบันทึกใน `docs/L1.md` (Before adding a dependency, check its maintainer and source the same way and record it.)

## References

1. Fox, A., & Patterson, D. (2021). *Engineering Software as a Service: An Agile Approach Using Cloud Computing* (2nd ed.), pp. 209-216. Used for the SMART check of our stories, the points and the velocity.
2. Cucumber. (2026). *Gherkin Reference*. https://cucumber.io/docs/gherkin/reference/ Used for the structure of our three feature files.