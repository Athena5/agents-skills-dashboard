# =============================================================================
# Gemini Enterprise Production Agent & Skills Governance — LookML Model
# =============================================================================

connection: "@{CONNECTION_NAME}"

include: "/explores/*.explore.lkml"
include: "/dashboards/*.dashboard.lookml"
include: "/tests/lookml/*.test.lkml"

datagroup: ge_usage_audit_streaming_dg {
  sql_trigger: SELECT MAX(event_timestamp) FROM `@{GCP_PROJECT_ID}.@{BQ_DATASET_ID}.view_usage_audit_interactions` ;;
  max_cache_age: "1 hour"
  label: "Gemini Enterprise Cloud Logging Stream"
  description: "Invalidates cache when new gemini_enterprise_user_activity rows arrive."
}

datagroup: ge_inventory_snapshot_hourly_dg {
  sql_trigger: SELECT MAX(last_synced_at) FROM `@{GCP_PROJECT_ID}.@{BQ_DATASET_ID}.dim_gemini_agent_catalog` ;;
  max_cache_age: "1 hour"
  label: "AgentService & SkillRegistry Hourly Snapshot"
  description: "Invalidates cache when dim_gemini_agent_catalog refreshes from hourly snapshots or audit logs."
}

datagroup: ge_export_metrics_daily_dg {
  sql_trigger: SELECT MAX(metrics_date) FROM `@{GCP_PROJECT_ID}.@{BQ_DATASET_ID}.view_ge_user_metrics_export_harmonized` ;;
  max_cache_age: "12 hours"
  label: "Gemini Enterprise analytics:exportMetrics Daily Batch"
  description: "Invalidates cache when daily analytics:exportMetrics snapshots land in BigQuery."
}

persist_with: ge_usage_audit_streaming_dg
