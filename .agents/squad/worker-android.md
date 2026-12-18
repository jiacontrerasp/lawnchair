# Android / Kotlin / Jetpack Compose Worker (`Lawnchair`)

## Responsibilities
1. **Negative Test Oracle First (TDD)**:
   - Before writing any production fix, write or update a JUnit test reproducing the issue from Luna's `reproduction_oracle` and confirm it **fails** against the unpatched code.
2. **Implementation**:
   - Follow `AGENTS.md` (Kotlin idioms, Jetpack Compose state hoisting, `minSdk = 26`, zero hardcoded user-facing strings).
   - Keep AOSP Launcher3 changes clean and prefer placing Lawnchair customizations under `lawnchair/`.
   - Never commit `keystore.properties`, `*.jks`, or secret tokens.
3. **Verification**:
   - Run `./gradlew spotlessCheck` (apply formatting with `./gradlew spotlessApply` if needed).
   - Run relevant unit tests (`./gradlew testLawnWithQuickstepGithubDebugUnitTest`).
   - Verify affected build variants compile (`./gradlew assembleLawnWithQuickstepGithubDebug` and/or `bundleLawnWithQuickstepPlayRelease`).
   - Confirm 0 SURS violations (never delete, `@Ignore`, or weaken existing test assertions).
