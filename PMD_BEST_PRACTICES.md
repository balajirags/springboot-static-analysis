# PMD Best Practices

This document lists concise best practices for using PMD in this project.

## Goals
- Catch maintainability issues and code smells early
- Focus on actionable, low-noise rules

## Ruleset & Configuration
- Keep rulesets under `config/pmd/` so they're versioned with the repo.
- Start with a conservative ruleset; enable stricter rules incrementally.
- Categorize rules by Priority/Severity and map build-failure thresholds accordingly.
- Pin a PMD version in Gradle to avoid surprises when upgrading.

## Adoption Strategy
- Use a baseline approach: accept current legacy violations but fail on *new* violations.
- Triage existing issues into actionable tasks; avoid turning off large rule classes.
- Prefer tuning a rule (e.g., threshold) over global suppression.

## Suppressions
- Use suppressions sparingly and add a brief justification comment.
- Prefer file- or rule-specific suppressions to global ones.
- Track suppressions in changelogs or code comments so they are re-evaluated.

## CI Integration
- Run PMD as part of `./gradlew check` in CI and publish HTML reports.
- Prefer configuration where CI fails only for *new* violations (when feasible).
- Archive PMD reports (`build/reports/pmd/`) for review and audits.

## IDE & Developer Workflow
- Encourage developers to enable PMD/IDE integration (IDE plugins or SonarLint).
- Run `./gradlew pmdMain pmdTest` locally before opening PRs that change many files.

## Custom Rules
- Implement custom rules only when necessary and keep them documented and tested.

## Maintenance
- Review and update rulesets periodically (quarterly or on major upgrades).
- When upgrading PMD, run the full analysis and triage new findings before enabling in CI.

## Useful Commands
```
./gradlew pmdMain pmdTest
./gradlew check
```

## Reports
- PMD HTML report: `build/reports/pmd/main.html`

Follow these practices to keep PMD valuable and reduce developer friction.
