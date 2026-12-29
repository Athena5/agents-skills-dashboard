include: "/views/refined/view_ge_user_metrics_export_harmonized_rfn.view.lkml"
include: "/views/refined/dim_gemini_agent_catalog_rfn.view.lkml"

# =============================================================================
# Explore 01: ge_user_metrics
# Daily analytics:exportMetrics user adoption and seat reclamation hub.
# =============================================================================

explore: ge_user_metrics {
  label: "01 Gemini Enterprise User-Level Metrics (analytics:exportMetrics)"
  description: "Daily user-level message volume, 1P vs 2P/3P agent mix, seat utilization, and license reclamation enforcing surface IS NULL deduplication."
  from: view_ge_user_metrics_export_harmonized
  view_name: view_ge_user_metrics_export_harmonized
  persist_with: ge_export_metrics_daily_dg

  join: dim_gemini_agent_catalog {
    type: left_outer
    relationship: many_to_one
    sql_on: ${view_ge_user_metrics_export_harmonized.agent_id} = ${dim_gemini_agent_catalog.agent_id} ;;
  }
}
