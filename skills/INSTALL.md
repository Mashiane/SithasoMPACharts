# SithasoMPACharts skills distribution

This folder contains the distributable agent skill for **SithasoMPACharts v10.19**.

## Contents

- This folder is the skill package: `SKILL.md`, `references/`, `evals/`, `agents/`, `tests/`.
- 16 regression cases and 12 independent-creation cases.
- The DataSet-only cookbook and the `ResetProperties`-first chart-reuse guidance.
- The B4A smoke-test, Renewable Energy Dashboard challenge and blind clinic dashboard projects.
- Validation records: local environment, API conformance, property alignment, skills gap and evaluation results.

## Install

Copy this `dist/skills` folder into the skills directory used by your coding agent and name it `sithasompacharts/`. The entry point is `SKILL.md`; keep `references/`, `evals/`, `agents/` and `tests/` beside it.

## Companion artifacts

| Artifact | Location |
|---|---|
| Library + dependencies | `../library/` |
| Demo APK (133 examples) | `../SithasoMPAChartsDemo.apk` |
| Challenge APK | `../IndependentEnergyDashboard.apk` |
| Smoke-test APK | `../ChartSmokeTests.apk` |

## Phase 1

Run the artifacts and record the results using
`tests/b4a/PHASE-1-RUN-SHEET.md`.

## Skill facts

- DataSet API only.
- `ResetProperties` first when reusing a chart; one host view.
- 133 examples: 127 chart examples plus 6 chapter challenges.
- v10.19 surface: 230 Designer properties, 238 runtime properties, 8 code-only, 122 fields/constants, 614 method entries.
- Library/API verification and compilation are complete; behavioral evaluations and device runtime remain pending.
