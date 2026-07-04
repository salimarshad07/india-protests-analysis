# India Protests Analysis (1947–2026)
[![DOI](https://zenodo.org/badge/DOI/10.5281/zenodo.21195454.svg)](https://doi.org/10.5281/zenodo.21195454)
### The Data Desk | *Facts. Context. Nothing else.*

**"Two Clocks at Jantar Mantar: What 50 Years of Indian Protests Say About Wangchuk's Fast"**

A data-driven look at how Indian protest movements have historically resolved — who negotiates, who cracks down, who simply waits it out — and what that history says about the ongoing CJP/Sonam Wangchuk protest at Jantar Mantar, Delhi (2026).

## What's in this repo

```
├── data/
│   └── india_protests_dataset_v1.csv   — 36-row dataset, 1947-2026
├── sql/
│   └── schema.sql                       — MySQL schema + all analysis queries
├── charts/
│   ├── duration_vs_success.png          — Finding 2 visual
│   ├── leadership_vs_success.png        — Finding 4 visual
│   └── *.py                             — chart generation scripts
├── docs/
│   ├── india-protests-analysis-updated.docx  — full article
│   └── india_protests_findings_log.md        — session-by-session findings + verification log
└── README.md
```

## Key Findings

1. **Government response by ruling party** — Congress-led governments (INC+UPA) show a higher full-success rate (~52%) than BJP-led governments (~25%) across 35 cases, though NDA-led governments notably favor *silence/stonewalling* over confrontation.
2. **Duration vs. success is a U-shape, not a line** — short (0-30 day) and very long (2+ year) protests both succeed ~50% of the time; the "danger zone" is the 1 month–2 year middle ground, where protests are most likely to fizzle out.
3. **Nonviolent tactics have a clean track record** — pure civil disobedience (Goa, Emergency-era resistance, Chipko) succeeded 3/3; the moment civil disobedience pairs with armed insurgency (Naga, Khalistan), success drops to 0/2.
4. **Leadership structure matters more than tactic alone** — organized political fronts succeed 83.3% of the time; solo hunger strikes, corrected for classification error, succeed only 25% of the time (1 of 4 cases) — directly relevant to how Wangchuk's individual fast is likely to play out vs. the CJP's organizational campaign.

## Methodology

35 historical protest movements were compiled and categorized by era, tactic, government response, and outcome. 9 of these 35 have been individually cross-verified against primary sources (Wikipedia's cited sources, Scroll.in, Global Nonviolent Action Database, contemporary reporting); the remaining 26 are compiled from general historical reference knowledge and flagged as not yet independently source-checked. The ongoing CJP/Wangchuk protest is tracked as a live 36th case, updated regularly as the situation develops.

Full methodology, caveats, and a disclosed self-audit (two corrections made and verified against the live database) are in the article (`docs/`) and findings log.

## Live Case Tracking

The CJP/Wangchuk protest (Jantar Mantar, Delhi) began June 20, 2026; Sonam Wangchuk began an indefinite hunger strike June 28, 2026. This is tracked as an ongoing case — see `protest_live_tracker` table in `sql/schema.sql` and the findings log for the latest health/response updates.

## Limitations

Several analysis categories have small sample sizes (n=4–9) and should be read as patterns worth noting, not statistically robust or causal claims. The dataset spans vastly different eras and protest types, so cross-era comparisons (by ruling party, by leadership structure) reflect correlation, not proven causation. See `docs/india_protests_findings_log.md` for full caveats and the source-verification status of each historical case.

## License / Use

Free to use, cite, or build on with attribution to The Data Desk. If you find an error or have a primary source for one of the unverified cases, open an issue or reach out.

---
*Part of [The Data Desk](https://data-desk.vercel.app) — data journalism from India, grounded in facts and nothing else.*
