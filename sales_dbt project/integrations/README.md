# Integrations

How this project connects to the rest of a sales data stack. These are configuration designs, written to each
tool's documented shape. **None has been run against the live service**; the dbt model they depend on
(`rpt_deal_health_for_crm`) is built and tested here.

| Tool | File | What it does |
|---|---|---|
| Hightouch + HubSpot | `hightouch/deal_health_sync.yml` | Writes a health flag back onto each open deal |
| Omni | `omni/sales_topic.yaml` | Topic and AI context that mirror the dbt metrics |
| dbt Cloud | `dbt_cloud/jobs.yml` | Slim CI, nightly build with freshness, weekday refresh |
| GitHub + Slack | `.github/workflows/sales-pipeline-analytics.yml` | CI on every change, Slack alert if main fails |
| Linear | `.github/pull_request_template.md` | Every PR links its ticket and lists what a reviewer should check |
| Redshift | `profiles.yml` | Commented target, plus sort and dist keys on the big facts |
