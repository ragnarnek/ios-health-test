# Progress – Apple Health test

## 27. 11. 2026 – test app written (branch health-test)
- Done: one-screen SwiftUI app (Sources/HealthTestApp.swift), XcodeGen project (project.yml), manual GitHub build
  (.github/workflows/build-ipa.yml), friend steps in README.md, decisions T1–T3.
- Not done: the code has never been compiled (no Mac). The first GitHub build is the compile check.
- Pushed to github.com/ragnarnek/ios-health-test (branch health-test), commits rewritten to the GitHub noreply
  email before the push.
- Was next: Arne creates a GitHub repository for this folder and approves XcodeGen in the build → push → run the build →
  a friend installs with AltStore and sends a screenshot.
- After the result: if it works, start Stage 1 of the iOS version on a new branch from release-11-published in the
  APP for all repository; if not, stop the iOS plan.
