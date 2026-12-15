# LOLA organic social media growth strategy

Research repository for the RDMAI project (WU Vienna, WS 2026/27) with LOLA market, Vienna.

**Research question:** How should LOLA design its social media presence to build awareness among gear owners and renters in Vienna?

**Approach:** benchmark ~20 accounts in five categories on Instagram and TikTok (profile audit), code ~150 posts from 10 of them against a codebook (content analysis), compare each post with its own account's median, and turn the patterns into a 13-part playbook for LOLA. AI does first-pass coding and computation; a blind 20% hand check verifies it; interpretation and recommendations stay human.

## Status (15 Dec 2026, interim)

| Item | Status |
|---|---|
| Codebook v0.1 (`codebook/`) | Draft |
| Agent brief 01 (`briefs/`) | Draft |
| Simulated pilot, 150 posts (`data/simulated/`) | Done: tests the pipeline only, **not evidence** |
| Code check (`scripts/check_codes.ps1`) | Passes on the simulated file; fails on a corrupted copy, as intended |
| Benchmark account list | 1 of 20 named (Wants&Needs) |
| Real data (`data/raw/`) | Not collected yet |
| 20% hand check | Not started (needs real data) |

## Files

```
README.md        this file
PROJECT.md       context and rules for humans and agents
LOG.md           one line per run
codebook/        codebook.md (definitions), allowed_values.csv (machine-readable codes)
briefs/          brief_01_classification.md (task brief for the agent)
data/raw/        real public post data (empty; never edited)
data/simulated/  simulated_pilot.csv (SIMULATED)
scripts/         simulate_pilot.ps1, check_codes.ps1, relative_performance.ps1
output/          script output
```

## Reproduce the simulated pilot (Windows PowerShell)

```
powershell -ExecutionPolicy Bypass -File scripts/simulate_pilot.ps1
powershell -ExecutionPolicy Bypass -File scripts/check_codes.ps1 -Data data/simulated/simulated_pilot.csv
powershell -ExecutionPolicy Bypass -File scripts/relative_performance.ps1 -In data/simulated/simulated_pilot.csv
```

The same seed (20261216) gives the same file.

## AI use

Documentation, codebook draft, brief draft and scripts were drafted with Claude (Anthropic) and are logged in `LOG.md`. Account selection, verification, interpretation and recommendations are the author's.
