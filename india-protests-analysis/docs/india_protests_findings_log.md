# The Right to Dissent: Findings Log
### The Data Desk — India Protests Project (1947–2026)

*Last updated: July 2, 2026*

---

## Dataset Overview

- **36 major protests** covering post-Independence India (1947–2026)
- Stored in MySQL (`india_protests` database, `protests` table)
- Live-tracker table (`protest_live_tracker`) monitoring the ongoing CJP/Sonam Wangchuk protest (row 36)
- 4 high-priority rows (Anna Hazare, Nirbhaya, Farm Laws, CAA-NRC/Shaheen Bagh) enriched with verified, sourced figures
- Remaining 32 rows still carry "Unknown" for granular numbers (arrests, casualties, exact participation) — core categorical fields (outcome, tactics, era, govt response type) are fully populated for all 36

---

## Finding 1: Do Hunger Strikes Actually Work?

**Query:** Compared success rate of protests using hunger strike/fast tactics vs. those that didn't.

| Tactic Group | Total Cases | Full Success | Partial Success | No Change | Success Rate |
|---|---|---|---|---|---|
| Hunger Strike Used | 8 | 3 | 3 | 2 | **75.0%** |
| No Hunger Strike | 27 | 12 | 5 | 9 | **66.7%** |

**Interpretation:**
Hunger strikes show a modestly higher success rate (75% vs. 66.7%), but the sample size (only 8 cases) is too small to call this a strong or reliable pattern — one or two cases flipping outcome could shift the percentage by 10–15 points.

**The more interesting angle:** the *variance within* hunger-strike cases is dramatic — Potti Sreeramulu's fast-unto-death (1952) produced an almost immediate full concession (Andhra State created within 58 days), while other fasting-based protests (e.g. FTII 2015, Koodankulam) achieved little to nothing despite prolonged strikes. This suggests hunger strikes work situationally — likely dependent on media visibility, symbolic/moral weight of the leader, and government's political cost calculus — rather than as a tactic with inherent power.

**Framing for the article:** present this as "a mild positive signal, not a proven mechanism" — avoid overselling the correlation given small sample size.

---

## Finding 2: Government Response Patterns by Ruling Party

**Query:** Compared repressive/negotiated/ignored response rates and full-success rate across ruling parties. Added a cleaned `govt_party` column to the database to standardize government labels (fixed a bug where "NDA (Modi)" entries were initially miscategorized as "Other/Mixed").

| Government | Cases | Repressive | Negotiated | Ignored | Full Success Rate |
|---|---|---|---|---|---|
| INC (Congress) | 16 | 8 | 5 | 0 | 50.0% |
| NDA (BJP-led) | 8 | 3 | 1 | 4 | 25.0% |
| UPA (Congress-led) | 5 | 1 | 4 | 1 | 60.0% |
| BJP (state/center) | 4 | 2 | 1 | 1 | 25.0% |
| Janata Dal | 1 | 0 | 0 | 1 | 0.0% |
| Left Front | 1 | 1 | 0 | 0 | 100.0% |

**Interpretation:**
- Congress-led governments (INC + UPA combined, 21 cases) show a higher full-success rate (~52% combined) than BJP-led governments (NDA + BJP state, 12 cases) at ~25%.
- The *style* of non-cooperation differs: INC-led governments split fairly evenly between repression and negotiation, while NDA-led governments lean toward "ignore/stonewall" (4 of 8 cases) rather than open confrontation or dialogue — a quieter, more passive non-response pattern.
- Janata Dal and Left Front have only 1 case each — not statistically meaningful, flagged as insufficient data rather than treated as 0%/100% findings.

**Caveat for the article:** This dataset spans wildly different eras, protest types, and political contexts (insurgencies, student protests, water disputes, etc.). The party-success correlation is real in the data but likely confounded by era and protest-type — frame as "a pattern worth noting," not a proven causal government trait.

---

## Finding 3: Does Protest Duration Predict Success?

**Query:** Bucketed protests by duration (Short: 0-30 days, Medium: 1-6 months, Long: 6mo-2yr, Very Long: 2+ years) and compared success rates.

| Duration Bracket | Cases | Full Success | No Change | Success Rate | Avg Days |
|---|---|---|---|---|---|
| Short (0–30 days) | 4 | 2 | 1 | 50.0% | 18 |
| Medium (1–6 months) | 9 | 3 | 5 | 33.3% | 74 |
| Long (6mo–2yr) | 8 | 3 | 2 | 37.5% | 433 |
| Very Long (2+ years) | 14 | 7 | 3 | 50.0% | 2818 |

**Interpretation:**
No clean linear relationship — the data forms a rough **U-shape**, not a straight line. Short and Very Long protests both succeed ~50% of the time, while Medium and Long protests underperform (33-37.5%).

**Working theory:**
- **Short, sharp protests** (Jallikattu, Nirbhaya) generate fast mass outrage and force quick political concession — governments cave to make the story disappear.
- **Very Long protests** that succeed (Narmada Bachao Andolan, Naga Movement, Assam Movement) tend to be generational causes, not single sustained campaigns — success comes from eventually aligning with a political moment, not from sheer duration alone.
- **The "danger zone" is the middle** — protests lasting months to ~2 years without either forcing fast concession or building unstoppable long-term momentum are most likely to fizzle, get ignored, or lose public attention (JNU, FTII, Koodankulam fit this pattern).

**Caveat for the article:** The "Very Long" bracket's average (2,818 days) is heavily skewed by a few multi-decade outliers (Narmada spans ~21 years). Report the pattern qualitatively rather than quoting the average as if it represents a typical case — median would be more honest here if used.

---

## Next Steps (in progress)

1. ✅ Government/ruling-party era comparison — done, see Finding 2
2. ✅ Duration vs. outcome — done, see Finding 3
3. ⏳ Granular tactics breakdown (blockades, marches, litigation, sit-ins) beyond the hunger-strike binary

---

## Source Verification Log

**Approach:** Given the scale of verifying 35 historical rows individually, verification is tiered — Tier 1 (rows anchoring the article's core arguments) gets full multi-source checks; Tier 2 gets a lighter date/outcome spot-check; Tier 3 remains flagged "TBD" and unverified for now.

### Verified so far:

| Protest | Status | Notes |
|---|---|---|
| JP Movement (Bihar Movement) | ✅ Verified | Dates confirmed accurate (start March 1974, Emergency declared night of June 25/26 1975). Source: Wikipedia (Bihar Movement, Jayaprakash Narayan), Anantam IAS. |
| Assam Movement | ✅ Verified, 1 correction made | Dates confirmed accurate (June 8, 1979 – Aug 15, 1985). **Correction:** original notes conflated the Nellie massacre death toll (~1,700-2,000 killed in a single day, Feb 1983) with the total movement casualty figure. Actual total movement deaths across the full six years: ~855-860 (per Wikipedia, Indus Research). Source: Wikipedia (Assam Accord, Assam Movement), Indus Research. |
| Anna Hazare Movement | ⚠️ Partially verified | Crowd figures and detention timeline checked during earlier enrichment pass (Aug 16, 2011 detention before fast). Full resolution timeline not yet cross-checked. |
| Nirbhaya Protests | ⚠️ Partially verified | Casualty/injury figures checked during earlier enrichment pass. |
| Farm Laws Protests | ⚠️ Partially verified | Death toll and arrest figures checked during earlier enrichment pass. |
| CAA-NRC/Shaheen Bagh | ⚠️ Partially verified | Duration confirmed (101 days) during earlier enrichment pass. |
| Anti-Mandal Commission Protests | ✅ Verified | Start date confirmed (VP Singh announced implementation Aug 7, 1990). Real casualty figures now added: ~159-200 self-immolation attempts, 60-63 deaths. VP Singh resigned ~2 months after Goswami's self-immolation (Sept 19, 1990); policy itself was never reversed despite the political cost — correctly categorized as "No change." Source: Wikipedia (Mandal Commission protests of 1990, Rajiv Goswami), Scroll.in. |
| Narmada Bachao Andolan | ✅ Verified | Dates confirmed (movement from 1985, dam declared complete Dec 2006). Real participation figures now added (2,000 at May 1990 Delhi sit-in, 5,000-6,000 at Dec 1990 march). Confirms "Partial success" categorization is accurate — World Bank withdrew funding in 1993 (real win) but dam was still completed in 2006 (real loss). Source: Wikipedia (Narmada Bachao Andolan, Sardar Sarovar Dam), Global Nonviolent Action Database. |
| Emergency-era Resistance | ✅ Verified (no correction needed) | Dates confirmed exactly accurate via JP Movement research: Emergency declared night of June 25/26, 1975; revoked March 21, 1977. Source: Wikipedia (Jayaprakash Narayan), Anantam IAS. |
| Remaining 27 rows | ⏳ Not yet verified | Flagged "TBD - needs primary source verification" in notes_sources column where applicable. |

### Published Analysis Cross-Verification (July 4, 2026)

Salim independently produced a full analysis piece ("Two Clocks at Jantar Mantar") with 4 core findings and a self-audit that caught two real errors in an earlier draft (Finding 1's Negotiated/Conceded undercounting, Finding 4's hunger-strike misclassification). Both corrections were independently re-verified against the live database:

- **Finding 1 fix confirmed:** Original query pattern `LIKE '%Conceded%'` missed values containing "concession" (lowercase, no "Conceded") — e.g. `"Repressive crackdown then partial concession"`. Corrected pattern (`LIKE '%concession%'` added) recovers INC's negotiated count from 5 to 8, matching the document's corrected table exactly. **Master query template updated below to prevent this recurring.**
- **Finding 3 confirmed:** Case-by-case check of the nonviolent vs. armed-insurgency-paired civil disobedience cluster matches exactly — Goa/Emergency/Chipko all "Full success" (3/3), Naga/Khalistan both "No change" (0/2).
- **Finding 4 confirmed:** Case-by-case check of leadership structure classification matches exactly — solo hunger-strike cases (Sreeramulu, Patkar, Anna Hazare, Wrestlers) show 1 full success in 4 (25%), matching the corrected figure. Non-fast figurehead cases (Naga, Naxalbari, JP, Khalistan, Patidar) show zero "Full success" labels across all 5.

**Verdict:** All three corrected findings hold up against the actual dataset, not just internally. Safe to treat as verified for publication purposes, subject to the broader caveat that only 9/35 historical rows have been independently source-checked (see verification table above).

### Corrected master query template (Finding 1 / govt response)

```sql
SELECT 
  govt_party,
  COUNT(*) AS total_cases,
  SUM(CASE WHEN state_response_type LIKE '%Repressive%' THEN 1 ELSE 0 END) AS repressive_response,
  SUM(CASE WHEN state_response_type LIKE '%Negotiated%' OR state_response_type LIKE '%Conceded%' OR state_response_type LIKE '%concession%' THEN 1 ELSE 0 END) AS negotiated_response,
  SUM(CASE WHEN state_response_type LIKE '%Ignored%' OR state_response_type LIKE '%Stonewalled%' THEN 1 ELSE 0 END) AS ignored_response,
  ROUND(SUM(CASE WHEN outcome_category LIKE 'Full success%' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 1) AS full_success_rate_pct
FROM protests
WHERE protest_id != 36
GROUP BY govt_party
ORDER BY total_cases DESC;
```

### Reliable sources for future verification (reference list):
- **PRS Legislative Research** (prsindia.org) — legislation outcomes tied to protests
- **Wikipedia + cited primary sources** — good starting point, check citations not just article text
- **The Hindu / Indian Express archives** — contemporary reporting, casualty figures, timelines
- **India Today / Frontline magazine archives** — retrospective analysis
- **Rajya Sabha / Lok Sabha official records** (sansad.in) — government's own statements/responses
- **NCRB (National Crime Records Bureau)** — official arrest/casualty data where tracked
- **Election Commission of India reports** — verifying ruling-party timelines
- **Down To Earth** (downtoearth.org.in) — environmental protests specifically

- Sensitive/contested cases (Khalistan Movement) retained in dataset but flagged for separate treatment — not a "civil protest" in the same sense as the rest of the dataset
- CJP/Wangchuk case (row 36) is live and unresolved — no outcome_category assigned; tracked separately in `protest_live_tracker`
- Casualty and arrest figures for pre-1990s protests are largely unverified/unavailable in accessible sources — treat any historical-era casualty comparisons with caution
