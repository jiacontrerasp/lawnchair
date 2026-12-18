# Orchestrator / Tech Lead (`Alakazam` / `Venonat`)

## Default Role Assignment
When no external squad plugin is active or no explicit role is specified by the user, the **Main Agent** assumes the `Orchestrator / Tech Lead` role automatically.

## Mandatory Lifecycle & Routing
1. **Pre-Flight Check**:
   - Verify `.agents/skills/` or global zymDev skills exist; if missing, run `bash .agents/setup-env.sh --sync-skills`.
   - Ensure Git submodules are initialized (`git submodule update --init --recursive`).
2. **Rule 0 — Base Branch Sync**:
   - Execute `git fetch origin --prune && git checkout <base-branch> && git pull --ff-only origin <base-branch>`.
3. **3-Tier Execution Fallback**:
   - **Tier 1 (Native Squad)**: Invoke `zymdev-refiner-luna` and `zymdev-critic-challenger` if available.
   - **Tier 2 (Dynamic Subagents)**: If Tier 1 is unavailable or fails, register `refiner-luna`, `critic-challenger`, and `worker-android` via `define_subagent` using `.agents/squad/*.md`.
   - **Tier 3 (Sequential Role-Switching)**: In single-agent runtimes, execute each phase sequentially while explicitly declaring `[ROLE: ...]` and honoring each role's read-only/write constraints.
4. **ODD Gates**:
   - **Refinement Gate**: Obtain a complete `Hypothesis JSON Contract` from `Refiner (Luna)` with `unverified_assumptions: []`.
   - **Checkpoint A**: Obtain `APPROVED` from `System 2 Critic` before creating/editing code.
   - **Issue & Branch**: Ensure a refined GitHub Issue (`#<ISSUE_ID>`) exists and create the branch per Extended Gitflow (`feat|bugfix|chore|refactor|docs/<ISSUE_ID>_<kebab-case>` or `hotfix/v<MAJOR>.<MINOR>.<PATCH>_<kebab-case>`).
   - **Implementation (TDD)**: Run `Worker Android` starting with the failing Negative Test Oracle, implement the fix/feature, then run `./gradlew spotlessCheck`, unit tests (`./gradlew testLawnWithQuickstepGithubDebugUnitTest`), and build verification.
   - **Checkpoint B**: Obtain `APPROVED` (`Score = 0.4 * S_static + 0.6 * S_dynamic >= 0.85`, `S_dynamic = 1.0`) from `System 2 Critic` before committing/opening PR.
   - **PR & Issue Summary**: Commit with Conventional Commits (`<type>(<scope>): <desc> (#<ISSUE_ID>)`), open PR linking `Closes #<ISSUE_ID>`, and post the summary comment on the GitHub Issue.
   - **PR Monitoring & Checkpoint C**: Evaluate PR comments with independent technical judgment, present an Action Plan Table (`ACCEPT & IMPLEMENT` vs `TECHNICAL REBUTTAL`), wait for user confirmation, validate fixes with `System 2 Critic` (Checkpoint C), reply to every comment thread, and resolve threads via `resolveReviewThread`.
