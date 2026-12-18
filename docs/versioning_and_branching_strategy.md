# Extended Gitflow Branching & Versioning Strategy — Lawnchair (`jiacontrerasp/lawnchair`)

## Summary

This document defines the branching, versioning, and automated release architecture for **`jiacontrerasp/lawnchair`**. It adapts Extended Gitflow to Android app development and aligns directly with the repository's GitHub Actions workflows (`.github/workflows/ci.yml`, `build_release_apk.yml`, `release_update.yml`, and `crowdin*.yml`).

The model is built around **three long-lived branches**:
- **`develop`**: Daily integration & **Alpha** builds.
- **`release/x.y.z`**: Stabilization & **Dev** preliminary builds.
- **`main`**: Production & **Stable** releases.

---

## 1. Perpetual & Release Branches

### 1.1. `main` — Production (`stable`)
- Canonical source of truth for production releases.
- **Read-Only for Direct Pushes**: Changes only enter via Pull Requests from `release/*` or `hotfix/*`.
- **Automated CI/CD**: Pushing/merging to `main` builds signed APK + AAB artifacts and publishes/updates the `stable` GitHub Release.
- Every production merge on `main` must be tagged with a Semantic Version (`vX.Y.Z`).

### 1.2. `develop` — Daily Integration (`alpha`)
- Primary integration branch for all ongoing work.
- All `feat/*`, `bugfix/*`, `chore/*`, `docs/*`, and `refactor/*` branches are created from `develop` and merged back via PR.
- **Automated CI/CD**: Pushing to `develop` runs `spotlessCheck`, builds APK + AAB variants, uploads Crowdin source strings, and publishes/updates the `alpha` prerelease on GitHub Releases.

### 1.3. `release/x.y.z` — Preliminary / Stabilization (`dev`)
- Created from `develop` when preparing a release (e.g., `release/1.0.0`).
- **Feature Freeze**: Only bug fixes, translation syncs, and release preparation commits are allowed.
- **Automated CI/CD**: Pushing to `release/x.y.z` builds APK + AAB and publishes/updates the `vx.y.z-dev` prerelease on GitHub Releases.
- **Mandatory Dual-Merge**: Once stabilized, `release/x.y.z` **must** be merged into **both** `main` (PR #1) and `develop` (PR #2) so stabilization fixes are never lost.

---

## 2. Short-Lived Task Branches

| Branch Type | Base Branch | Target PR Branch | Naming Convention |
| :--- | :--- | :--- | :--- |
| **Feature** | `develop` | `develop` | `feat/<issue-id>_<short-kebab-description>` |
| **Bugfix (Dev)** | `develop` | `develop` | `bugfix/<issue-id>_<short-kebab-description>` |
| **Bugfix (Release)** | `release/x.y.z` | `release/x.y.z` | `bugfix/<issue-id>_<short-kebab-description>` |
| **Chore / Refactor / Docs** | `develop` | `develop` | `chore\|refactor\|docs/<issue-id>_<short-kebab-description>` |
| **Hotfix (Production)** | `main` | `main` **and** `develop` (Double PR) | `hotfix/v<X.Y.Z>_<short-kebab-description>` |

---

## 3. Conventional Commits & Semantic Versioning

All commits **must** follow **Conventional Commits**:
```text
<type>(<scope>): <short description in lowercase> (#<issue_id>)
```

- `feat`: New feature (`MINOR` bump).
- `fix`: Bug fix or hotfix (`PATCH` bump).
- `refactor`: Code restructuring without changing external behavior.
- `test`: Unit/instrumentation tests.
- `chore`: Dependencies, Gradle/build, CI maintenance.
- `docs`: Documentation changes.
- `BREAKING CHANGE:` in commit footer (`MAJOR` bump).

---

## 4. CI/CD Release Mapping (APK + AAB)

| Branch | GitHub Release Tag | Pre-release | Artifacts Published |
| :--- | :--- | :--- | :--- |
| `develop` | `alpha` | Yes | `.apk` + `.aab` |
| `release/x.y.z` | `vx.y.z-dev` | Yes | `.apk` + `.aab` |
| `main` | `stable` | No | `.apk` + `.aab` |
