include: "/views/refined/fct_skill_invocations_rfn.view.lkml"
include: "/views/refined/dim_gemini_agent_catalog_rfn.view.lkml"

# =============================================================================
# Explore 06: ge_skill_invocations
# Skills selection funnel & invocation stream joined to the catalog.
# =============================================================================

explore: ge_skill_invocations {
  label: "06 Skills Selection Funnel & Runtime Invocations"
  description: "Tracks Skill invocations, FETCH/SELECTION events, candidate-vs-selected funnel, and user adoption joined to dim_gemini_agent_catalog."
  from: fct_skill_invocations
  view_name: fct_skill_invocations
  persist_with: ge_usage_audit_streaming_dg

  join: dim_gemini_agent_catalog {
    type: left_outer
    relationship: many_to_one
    sql_on: ${fct_skill_invocations.skill_id} = ${dim_gemini_agent_catalog.agent_id} ;;
  }
}
