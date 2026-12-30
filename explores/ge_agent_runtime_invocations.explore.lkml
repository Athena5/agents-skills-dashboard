include: "/views/refined/fct_gemini_agent_invocations_rfn.view.lkml"
include: "/views/refined/dim_gemini_agent_catalog_rfn.view.lkml"

# =============================================================================
# Explore 05: ge_agent_runtime_invocations
# Granular runtime turn telemetry joined to the Agent & Skill catalog.
# =============================================================================

explore: ge_agent_runtime_invocations {
  label: "05 Low-Code Agent Runtime Invocations & Token Telemetry"
  description: "Turn-level agent invocation logs joined to dim_gemini_agent_catalog for daily invocation trends by agent type, caller, model, and status."
  from: fct_gemini_agent_invocations
  view_name: fct_gemini_agent_invocations
  persist_with: ge_usage_audit_streaming_dg

  join: dim_gemini_agent_catalog {
    type: left_outer
    relationship: many_to_one
    sql_on: ${fct_gemini_agent_invocations.agent_id} = ${dim_gemini_agent_catalog.agent_id} ;;
  }
}
