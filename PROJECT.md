# PROJECT.md: LOLA organic social media benchmark

Context for anyone, human or agent, working in this repository. Read this before any run.

## What this is

- **Course:** Revolutionize Digital Marketing Techniques with AI & Smart Tools (RDMAI), WU Vienna, WS 2026/27. Lecturer: Radek Karpienko.
- **Client:** LOLA market, a peer-to-peer marketplace in Vienna for renting, sharing and lending equipment. Live on iOS and Android since March 2026.
- **Research question:** How should LOLA design its social media presence to build awareness among gear owners and renters in Vienna?
- **Sub-question:** Which content formats, hooks and social media strategies achieve above-average performance among successful benchmark accounts on Instagram and TikTok, and how can LOLA adapt these strategies?
- **Final deliverable:** a 13-part organic social media playbook for LOLA. Every recommendation is labelled `data-backed`, `experience-based` or `hypothesis`.

## Who decides what

| Human (Aaron Ricketts) | AI (Claude) |
|---|---|
| Selects benchmark accounts | Transcribes and structures posts |
| Collects public post data | Codes posts against the codebook (first pass) |
| Hand-codes the 20% verification sample | Cleans data, computes relative performance |
| Interprets patterns, judges transferability to LOLA | Runs summary statistics and draws charts |
| Writes the recommendations | Drafts documentation, attributed in LOG.md |

## Folders

| Folder | Content | Rule |
|---|---|---|
| `data/raw/` | Public post data as collected | Never edited, only read |
| `data/simulated/` | Simulated data for testing the pipeline | Never reported as findings |
| `codebook/` | Variable definitions and allowed codes | Changes are logged |
| `briefs/` | Task briefs given to the agent | One brief per task |
| `scripts/` | Every number comes from a script here | Re-runnable |
| `output/` | Everything the agent writes | May be overwritten |

## Never

- Edit `data/raw/`.
- Post, comment, like, follow or send messages on any platform, or log in to platform accounts.
- Scrape against a platform's terms. Public metrics are collected by hand.
- Store personal data beyond public account handles.
- Report simulated numbers as findings, or type a number that no script produced.
- Pay for anything or sign up for anything.

## Always

- One line per run in `LOG.md`: date, who/what, what changed, check result.
- Label every number as `observed`, `simulated` or `preliminary`.
- Mark text the AI drafted.
