include: "/views/refined/view_usage_audit_interactions_rfn.view.lkml"
include: "/views/refined/dim_gemini_agent_catalog_rfn.view.lkml"

# =============================================================================
# Explore 02: ge_usage_audit_interactions
# Cloud Logging interaction stream joined on trace to inference token counts.
# =============================================================================

explore: ge_usage_audit_interactions {
  label: "02 Gemini Enterprise Usage Auditing Interaction Logs"
  description: "Audits prompt/response interaction logs, elision posture, grounding feedback, jailbreak flags, and trace-joined LLM tokens."
  from: view_usage_audit_interactions
  view_name: view_usage_audit_interactions
  persist_with: ge_usage_audit_streaming_dg

  join: dim_gemini_agent_catalog {
    type: left_outer
    relationship: many_to_one
    sql_on: ${view_usage_audit_interactions.agent_id} = ${dim_gemini_agent_catalog.agent_id} ;;
  }
}
