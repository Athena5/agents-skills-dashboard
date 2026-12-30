include: "/views/refined/fct_ge_bq_slot_cost_attribution_rfn.view.lkml"

# =============================================================================
# Explore 03: ge_bigquery_slot_finops
# Verified BigQuery agent SQL jobs joined to Cloud Billing Export slot SKUs.
# =============================================================================

explore: ge_bigquery_slot_finops {
  label: "03 BigQuery Agent FinOps & RLS-Safe Slot Attribution"
  description: "Tracks labeled BigQuery agent jobs (ca-bq-job, goog-mcp-client, goog-mcp-server, mcp-toolbox-tool) with RLS-safe Cloud Billing slot cost pro-ration."
  from: fct_ge_bq_slot_cost_attribution
  view_name: fct_ge_bq_slot_cost_attribution
  persist_with: ge_usage_audit_streaming_dg
}
