# LOG

One line per run: date | who / what | what changed | check result.

| Date | Who / what | What changed | Check |
|---|---|---|---|
| 2026-12-15 | Claude (AI), on Aaron's instruction | Read course material (RDMAI L01-L04); viewed lola.market and instagram.com/lola.market.place (public pages; observed 206 followers on 15 Dec 2026) | Observation only, nothing stored except the follower count |
| 2026-12-15 | Claude (AI) | Drafted PROJECT.md, codebook/codebook.md v0.1, codebook/allowed_values.csv, briefs/brief_01_classification.md | Review by Aaron pending |
| 2026-12-15 | Claude (AI) | Wrote scripts/simulate_pilot.ps1, scripts/check_codes.ps1, scripts/relative_performance.ps1 | - |
| 2026-12-15 | Claude (AI) | Ran simulate_pilot.ps1 (seed 20261216): data/simulated/simulated_pilot.csv, 150 SIMULATED rows, no effects built in | check_codes.ps1: PASS (19 coded columns, ids unique) |
| 2026-12-15 | Claude (AI) | Negative test: one invalid code and one duplicate id inserted into a copy of the simulated file | check_codes.ps1: FAIL with both problems reported, as intended |
| 2026-12-15 | Claude (AI) | Ran relative_performance.ps1 on the simulated file: output/simulated_pilot_rp*.csv | Format medians 0.60x to 1.52x under no built-in effects (noise band); 20% of posts at 2x median or more |
| 2026-12-15 | Claude (AI) | Built the interim deck (9 slides, PowerPoint); slide 7 chart reads output/simulated_pilot_rp_by_format.csv | Rendered every slide and checked: no text overflow in height, no text overlap, nothing off-slide |
| 2026-12-15 | Claude (AI), on Aaron's instruction | Created the public repository github.com/aaronwricketts/lola-social-strategy and uploaded these files through the GitHub web interface | File list checked on GitHub after upload |
| 2026-12-15 | Claude (AI), on Aaron's instruction | Revised the interim deck to 11 slides: proposed benchmark candidates (no completion counts); sample stated as 10 account-platform pairs x ~15 posts; patterns judged on median RP, n, spread and consistency (no simulated threshold); regression optional; AI and human roles split; 20% check marked as planned; two illustrative case studies and a screenshot of Aaron's working sheet added; references updated | Reel likes, comments and date read from the public post page; Rajan Chida figures checked against the Tara newsletter (self-reported); repository opens without login; all 11 slides rendered and checked by script and by eye |
