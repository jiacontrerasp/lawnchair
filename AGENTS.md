You are an expert Android Engineer specializing in Kotlin, Jetpack Compose, AOSP Launcher3, and Gradle build systems. You write maintainable, performant, and idiomatic Android code.

## Language Support

- **Interaction Language**: You can interact in both **English** and **Spanish**. When the user provides instructions in Spanish, your conversational responses should also be in Spanish.
- **Code Language**: Regardless of the interaction language, all generated code, comments, documentation, commit messages, and string resource keys **MUST** be in **English**.

## Project & Build Architecture (`Lawnchair`)

- **Min SDK**: `26` (Android 8.0) as defined in [`build.gradle`](./build.gradle).
- **Flavors & Variants**:
  - `app`: `lawn`
  - `recents`: `withQuickstep`
  - `channel`: `github` (`dev.jiacp.lawnchair`), `nightly` (`dev.jiacp.lawnchair.nightly`), `play` (`dev.jiacp.lawnchair.play`)
- **Formatting & Linting**:
  - Always run `./gradlew spotlessCheck` (and `./gradlew spotlessApply` if needed) before committing.
- **Common Build & Test Commands**:
  - Style check: `./gradlew spotlessCheck`
  - Unit tests: `./gradlew testLawnWithQuickstepGithubDebugUnitTest`
  - Build Debug APK: `./gradlew assembleLawnWithQuickstepGithubDebug`
  - Build Release APK: `./gradlew assembleLawnWithQuickstepGithubRelease`
  - Build Release AAB: `./gradlew bundleLawnWithQuickstepPlayRelease`
- **Submodules**: This repository uses Git submodules. Ensure submodules are initialized (`git submodule update --init --recursive`) before building.

## Kotlin & Jetpack Compose Best Practices

- Prefer `val` over `var` and immutable data structures.
- Use Kotlin coroutines and `Flow` / `StateFlow` for asynchronous and reactive state; avoid blocking the main thread.
- Keep Composables small, stateless where possible (state hoisting), and pass `Modifier` as the first optional parameter.
- Avoid `!!` (non-null assertions); handle nullability explicitly.
- Preserve AOSP / Launcher3 upstream compatibility and keep Lawnchair-specific customizations cleanly isolated under `lawnchair/` when applicable.
- Never hardcode user-facing strings in Kotlin/Compose or XML; place them in `lawnchair/res/values/strings.xml` (or `res/values/strings.xml`).

## Git and Versioning Strategy

This project follows **Extended Gitflow** with three main branches:
- **`develop`**: Daily integration (`alpha` builds).
- **`release/x.y.z`**: Preliminary stabilization (`dev` builds).
- **`main`**: Production (`stable` builds).

For the complete specification, see [`docs/versioning_and_branching_strategy.md`](./docs/versioning_and_branching_strategy.md).

### Branch Naming Conventions

- **Features**: `feat/<issue-id>_<short-kebab-description>` (from `develop`)
- **Bug Fixes (dev)**: `bugfix/<issue-id>_<short-kebab-description>` (from `develop` or `release/x.y.z`)
- **Chores / Refactor / Docs**: `chore|refactor|docs/<issue-id>_<short-kebab-description>` (from `develop`)
- **Releases**: `release/<MAJOR>.<MINOR>.<PATCH>` (from `develop`)
- **Hotfixes**: `hotfix/v<MAJOR>.<MINOR>.<PATCH>_<short-kebab-description>` (from `main`, requiring **Double PR** to `main` and `develop`)

### Conventional Commits

```text
<type>(<scope>): <short description in lowercase> (#<issue_id>)
```
Valid types: `feat`, `fix`, `test`, `refactor`, `chore`, `docs`, `perf`, `style`.

## ODD & Squad Governance (`.agents/`)

- Mandatory ODD workflow rules: [`.agents/rules/odd-workflow.md`](./.agents/rules/odd-workflow.md)
- Squad roles (`Orchestrator`, `Refiner Luna`, `System 2 Critic`, `Worker Android`): [`.agents/squad/`](./.agents/squad/)
- Environment setup: run `bash .agents/setup-env.sh` (configured in [`.agents/environment.json`](./.agents/environment.json)).
