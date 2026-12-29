include: "/views/refined/view_agent_governance_summary_rfn.view.lkml"
include: "/views/refined/dim_gemini_agent_permissions_rfn.view.lkml"
include: "/views/refined/dim_gemini_agent_iam_proposals_rfn.view.lkml"

# =============================================================================
# Explore 04: ge_agent_and_skill_governance
# Consolidated Low-Code Agent & Skills Governance Mart joined to granular
# IAM Role Bindings (Member Type & Roles) and IAM Review Proposals.
# =============================================================================

explore: ge_agent_and_skill_governance {
  label: "04 Low-Code Agent & Skills Lifecycle, IAM Roles & Review Governance"
  description: "Unifies Agent/Skill catalog metadata, Review Pending State, Author Email, IAM Member Types & Roles (Agent Owner, Agent User, Agent Editor, Agent Viewer), and runtime invocations."
  from: view_agent_governance_summary
  view_name: view_agent_governance_summary
  persist_with: ge_inventory_snapshot_hourly_dg

  join: dim_gemini_agent_permissions {
    type: left_outer
    relationship: one_to_many
    sql_on: ${view_agent_governance_summary.agent_id} = ${dim_gemini_agent_permissions.agent_id} ;;
  }

  join: dim_gemini_agent_iam_proposals {
    type: left_outer
    relationship: one_to_many
    sql_on: ${view_agent_governance_summary.agent_id} = ${dim_gemini_agent_iam_proposals.agent_id} ;;
  }
}
