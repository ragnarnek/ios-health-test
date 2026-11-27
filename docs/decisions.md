# Decisions – Apple Health test

## T1. Why a separate test app (27. 11. 2026)
Nobody has shown that a free Apple ID can sign an app with the HealthKit entitlement through AltStore or SideStore
(stage 0 check, sources in README.md). Before building the whole iOS version of APP for all, this tiny app answers
one question on a real iPhone: does Apple Health give data to a free-signed app?

## T2. Separate repository
The test lives in its own git repository, not in the APP for all repository. It holds about 100 lines of Swift and no
app code or user data, so it can be a public GitHub repository, where macOS builds are free. The real app's code stays
private.

Arne chose a **public** repository for this test only (27. 11. 2026). The APP for all code is not pushed there.

## T3. Small details decided
- Bundle id `com.appforall.healthtest`. AltStore and SideStore change it to each friend's own team when they sign.
- iOS 16 or newer, iPhone only, portrait.
- Read only: steps, heart rate, resting heart rate, sleep, workouts, VO2max. Nothing is written to Apple Health.
- The app has no network code. Results are only shown on the screen.
- The .ipa is built without signing, then given an ad-hoc signature (`codesign --sign -`) that only carries the
  HealthKit entitlement. No certificate, key, Apple ID or password is used anywhere. AltStore/SideStore read the
  entitlement from this signature and re-sign with the friend's Apple ID.
- The Xcode project is generated in the build from `project.yml` by XcodeGen, because an Xcode project file cannot be
  made reliably without a Mac. Arne approved XcodeGen (yonaskolb, MIT, about 10 MB) only inside the GitHub build,
  not on his computer (27. 11. 2026).
- The build runs only by hand (workflow_dispatch). The .ipa is kept 14 days as a workflow artifact.

## Risks before this stage (and how they are checked)
1. **The entitlement is lost in the .ipa** (unsigned build drops it) → the workflow prints the entitlements of the
   finished app (`codesign -d --entitlements -`); the log must show `com.apple.developer.healthkit`.
2. **Swift code does not compile** (no Mac here) → the first GitHub build is the compile check; the log shows the error
   line, fix and run again.
3. **Health says "allowed" but gives nothing** (read permission is hidden by Apple) → the test reads steps, which every
   iPhone counts by itself; 0 steps for 7 days means it does not work, more than 0 means it works.
