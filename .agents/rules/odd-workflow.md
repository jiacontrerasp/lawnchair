# Organic-Driven Development (ODD) & Eco-Evolve Project Rules — Lawnchair (`jiacontrerasp/lawnchair`)

This rule file governs all autonomous and interactive agent sessions (`Orchestrator`, `Luna`, `Critic`, `Worker Android`) in **`jiacontrerasp/lawnchair`**. Every rule below is mandatory.

---

## 0. Mandatory Base Branch Pull Before Any Task (`git pull` First)

Before starting Read-Only exploration, refining an issue, or creating a working branch, you **MUST** update the target base branch (`develop`, `release/x.y.z`, or `main`) from `origin`:

```bash
git fetch origin --prune
git checkout develop
git pull --ff-only origin develop
```

*(Use `release/x.y.z` for stabilization bugfixes labeled `release`, or `main` for production `hotfix` issues).*

---

## 1. Pre-Code Refinement & Zero-Doubt Gate

1. **No Unrefined Coding**: Do not modify application or test files unless the task has a refined GitHub Issue (`#<ISSUE_ID>`) under ODD (`Hypothesis JSON Contract` with `reproduction_oracle` and `branch_strategy`).
2. **Zero-Doubt Circuit Breaker (`Needs your decision`)**:
   - Perform Read-Only exploration (`rg`, `read_file`) of the target Kotlin/Compose/Java/XML files and their unit tests first.
   - If any business rule, Launcher3 behavior, UI/UX detail, string resource, or edge case has **any** doubt or unverified assumption, **STOP immediately** in state **`Needs your decision`** and ask the user (maximum 2 closed-ended surgical questions). Never guess.

---

## 2. Mandatory System 2 (`Critic`) Validation at All 3 Lifecycle Checkpoints

Every task **MUST** pass isolated System 2 Critic validation at **three** checkpoints:

- **Checkpoint A — Refinement Validation**: Pre-code falsification of Luna's `Hypothesis JSON Contract` to ensure zero unverified assumptions and zero broken contracts.
- **Checkpoint B — Implementation Validation**: Post-code audit of `git diff`, `./gradlew spotlessCheck`, unit test logs, and APK/AAB build checks ($\text{Score} = 0.4 \cdot S_{\text{static}} + 0.6 \cdot S_{\text{dynamic}} \ge 0.85$, $S_{\text{dynamic}} = 1.0$) before committing/opening the PR.
- **Checkpoint C — PR Review Fix Validation**: Post-fix audit of any code changes made to address PR review comments before pushing to the PR branch.

---

## 3. Explicit Task Condition Fulfillment Matrix

Before creating a commit or Pull Request, verify and present an explicit fulfillment checklist confirming that the implementation satisfies:
1. **100% of the Acceptance Criteria** defined in the ODD refinement (`Layer 2`).
2. **100% of the original user report**, reproduction steps, and visual/log attachments (`Layer 1`).
3. **Negative Test Oracle & `SURS`**: Unit tests and `./gradlew spotlessCheck` pass without deleting, skipping (`@Ignore`), or weakening any pre-existing test assertions.

---

## 4. Extended Gitflow Branching, Conventional Commits, PR & Issue Summary Comment

1. **Branch Naming Convention**:
   - Features: `feat/<ISSUE_ID>_<kebab-case-description>` (from `develop`)
   - Bugfixes: `bugfix/<ISSUE_ID>_<kebab-case-description>` (from `develop` or `release/x.y.z`)
   - Chores / Refactor / Docs: `chore|refactor|docs/<ISSUE_ID>_<kebab-case-description>` (from `develop`)
   - Hotfixes: `hotfix/v<MAJOR>.<MINOR>.<PATCH>_<kebab-case-description>` (from `main`, requiring **Double PR** to `main` and `develop`)
2. **Conventional Commits**:
   ```text
   <type>(<scope>): <concise description> (#<ISSUE_ID>)
   ```
3. **Pull Request Creation & Issue Summary Comment**:
   Open the PR linking `Closes #<ISSUE_ID>`, then post an executive summary comment on the GitHub Issue:
   ```bash
   gh issue comment <ISSUE_ID> --repo jiacontrerasp/lawnchair --body "### ✅ Resumen de Implementación ODD

- **Rama**: \`<branch-name>\`
- **Pull Request**: #<PR_NUMBER>
- **Resumen de Cambios**: <descripción concisa de la solución implementada>
- **Verificación (System 2 + Gradle)**: \`./gradlew spotlessCheck\` y tests en verde, validado por System 2 Critic."
   ```

---

## 5. Proactive PR Monitoring, Independent Judgment & User Confirmation on Action Plan

1. Offer to monitor the PR after creation.
2. Evaluate every PR review comment with **independent technical judgment** against `AGENTS.md` and Android/Kotlin best practices.
3. Build an **Action Plan Table** (`ACCEPT & IMPLEMENT` vs `TECHNICAL REBUTTAL`), transition to **`Needs your decision`**, and **WAIT for explicit user confirmation before modifying any code**.
4. Once confirmed and validated (Checkpoint C), reply to every comment thread (`gh api .../comments/<ID>/replies`) and resolve every thread via GraphQL (`resolveReviewThread`).
