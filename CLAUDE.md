# SaltedCX BigQuery Setup

Queries and tooling for analyzing SaltedCX AI call scores in BigQuery.

## Prerequisites

- BigQuery access approved via `grp_gcloud_bigquery_pii` (see Step 1 in setup guide)
- Python 3.8+ with `google-cloud-bigquery` installed: `pip install google-cloud-bigquery`
- Application Default Credentials configured: `gcloud auth application-default login`

## Step 3 — Verify access

```bash
python verify_bigquery_access.py
```

Expected output: a table listing `raw_saltedcx_b2b_engagement`, `raw_saltedcx_b2b_agent`, etc.

If you get a permissions error, quit and reopen Claude Code (or refresh your Cowork session) to pick up the newly granted IAM role, then retry.

## Step 4 — Run analysis queries

All queries live in `queries/`. Before running, replace the placeholder rep names in the `IN()` list with your team's names **exactly as they appear in Salesforce** — these match the `agent_name` field in BigQuery.

| File | Purpose |
|------|---------|
| `queries/team_ai_scores_90d.sql` | Average AI scores per rep, last 90 days (Step 4 starter query) |
| `queries/rep_score_trend_weekly.sql` | Weekly score trend per rep — tracks coaching progress |
| `queries/effort_vs_quality.sql` | Call volume vs. quality — identifies coaching targets |

### Running via Claude (Cowork or Claude Code)

Paste a query directly into the chat, prefixed with your context. Example:

```
From `prj-grp-dataview-prod-1ff9.ingestion_saltedcx.raw_saltedcx_b2b_engagement`,
show me average AI scores (clarity, empathy, persuasion, adherence, adaptability)
per rep for the last 90 days. Filter to channel_type = 'Voice' and direction =
'Outbound'. Minimum 10 calls per rep. Sort by customer_satisfaction descending.
Reps: Jane Smith, John Doe, Alex Rivera
```

### Running directly in BigQuery console

1. Go to [console.cloud.google.com/bigquery](https://console.cloud.google.com/bigquery)
2. Select project `prj-grp-dataview-prod-1ff9`
3. Paste any query from `queries/`, fill in rep names, run

## Dataset reference

Project: `prj-grp-dataview-prod-1ff9`
Dataset: `ingestion_saltedcx`

Key fields in `raw_saltedcx_b2b_engagement`:

| Field | Description |
|-------|-------------|
| `agent_name` | Rep name (matches Salesforce) |
| `call_date` | Date of call |
| `channel_type` | `Voice`, `Chat`, etc. |
| `direction` | `Outbound` or `Inbound` |
| `score_clarity` | AI clarity score (0–100) |
| `score_empathy` | AI empathy score |
| `score_persuasion` | AI persuasion score |
| `score_adherence` | AI adherence score |
| `score_adaptability` | AI adaptability score |
| `score_customer_satisfaction` | AI customer satisfaction score |
| `call_duration_seconds` | Call length |
