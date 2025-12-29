# Spring Boot Static Code Analysis Setup

This repository provides a ready-made Gradle-based static analysis setup you can copy into your project.

## 🚀 Tools Used
- **Spotless** – Style & convention checks
- **PMD** – Code smells + Method/Class length limits
- **SpotBugs + FindSecBugs** – Bug & security flaw detection
- **JaCoCo** – Code coverage (fails if < 90%)

## 🔧 Failing Build Conditions
| Category | Rule |
|-----------|------|
| Method length | > 30 lines |
| Class length | > 150 lines |
| Code coverage | < 90% |
| Security CVE | CVSS ≥ 7 |
| Any static violation | Build fails |

## 🧩 Run Commands
```bash
./gradlew clean check
```

Reports generated in:
- `build/reports/checkstyle/main.html`
- `build/reports/pmd/main.html`
- `build/reports/spotbugs/main.html`
- `build/reports/dependency-check/`
- `build/reports/jacoco/test/html/index.html`

### Dependency scanning

This repo includes OWASP Dependency-Check configured in `build.gradle`.
- The plugin is `org.owasp.dependencycheck` and the threshold is set via `failBuildOnCVSS` (default here: 7.0).
- The `dependencyCheckAnalyze` task runs the scan and produces `build/reports/dependency-check/` HTML and XML reports.

Run a dependency scan locally:
```bash
./gradlew dependencyCheckAnalyze
open build/reports/dependency-check/index.html
```

To treat current findings as baseline (so CI fails only on new high-severity findings), generate and commit the current report or maintain a baseline file in `config/dependency-check/` and update CI to compare.


## Use this repo as a template

You can copy relevant config and scripts into your project to quickly enable the same static analysis setup.

Recommended quick steps:

1. Copy configuration files and folders into your project root (adjust paths if needed):
	- `config/pmd/` — PMD rules and `suppressions.xml`
	- `config/pmd/pmd-rules-kotlin.xml` — Kotlin PMD rules (optional)
	- `.githooks/` and `scripts/install-git-hooks.sh` — versioned Git hooks and installer

2. Add or update Gradle plugins and tasks in your `build.gradle`:
	- Apply `pmd`, `spotbugs`, `jacoco` as needed.
	- Add Spotless (`com.diffplug.spotless`) and configure `spotlessCheck` / `spotlessApply`.

3. Install Git hooks(Optional) for your team (run once locally):

```bash
chmod +x scripts/install-git-hooks.sh
./scripts/install-git-hooks.sh
chmod +x .githooks/*
```

### Secrets scanning with Talisman

This repo includes a Talisman installer and a pre-commit hook that runs Talisman to scan staged changes for potential secrets.

Install and enable Talisman hooks:
```bash
chmod +x scripts/install-talisman.sh scripts/install-git-hooks.sh
./scripts/install-talisman.sh      # installs talisman to .githooks/tools or via brew
./scripts/install-git-hooks.sh     # points git to .githooks
chmod +x .githooks/pre-commit
```

Behavior:
- On commit, the pre-commit hook runs `spotlessApply` then `spotlessCheck` then the Talisman scan.
- If Talisman detects potential secrets, the commit is blocked. Update the hook or rules if specific patterns need excluding.

4. Generate and commit baselines (if you want to treat existing violations as warnings):

```bash
# PMD baseline
./gradlew pmdMain
cp build/reports/pmd/main.xml config/pmd/pmd-baseline.xml
git add config/pmd/pmd-baseline.xml && git commit -m "chore: add PMD baseline"

```

5. Run checks locally before committing or in CI:

```bash
./gradlew spotlessCheck pmdMain test jacocoTestCoverageVerification
```

6. CI integration suggestions:
	- Run `./gradlew check` (or the specific tasks) as part of your CI pipeline.
	- Publish HTML reports from `build/reports/` as CI artifacts for reviewers.

Notes:
- Update rule thresholds (e.g., cyclomatic, NCSS) in `config/pmd/pmd-rules.xml` to match your team's tolerance.
- Keep suppressions documented and revisit them periodically; prefer targeted suppressions over global ignores.
