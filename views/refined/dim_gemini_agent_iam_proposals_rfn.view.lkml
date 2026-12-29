include: "/views/raw/dim_gemini_agent_iam_proposals.view.lkml"

# =============================================================================
# Refined View: +dim_gemini_agent_iam_proposals
# Pending / Approved / Rejected Agent IAM sharing review proposals.
# =============================================================================

view: +dim_gemini_agent_iam_proposals {
  # --- 1. Keys ---
  dimension: proposal_id {
    group_label: "01 Proposal Identity"
    label: "Proposal ID"
  }

  dimension: agent_id {
    group_label: "01 Proposal Identity"
    label: "Agent / Skill ID"
  }

  # --- 2. Dimensions ---
  dimension: member_type {
    group_label: "02 Proposed Access"
    label: "Proposed Member Type"
  }

  dimension: member_email {
    group_label: "02 Proposed Access"
    label: "Proposed Principal"
  }

  dimension: role_display_name {
    group_label: "02 Proposed Access"
    label: "Proposed Role"
  }

  dimension: proposal_state {
    group_label: "03 Review Status"
    label: "Proposal State"
  }

  dimension: proposal_state_badge {
    type: string
    group_label: "03 Review Status"
    label: "Proposal State (Badge)"
    sql: COALESCE(${proposal_state}, 'UNKNOWN') ;;
    html: {% if value == 'APPROVED' or value == 'ALREADY_FULFILLED' %}
      <span style="background-color:#16a34a;color:#ffffff;padding:2px 8px;border-radius:4px;font-weight:600;font-size:11px;">{{ value }}</span>
    {% elsif value == 'ACTIVE' %}
      <span style="background-color:#d97706;color:#ffffff;padding:2px 8px;border-radius:4px;font-weight:600;font-size:11px;">PENDING ({{ value }})</span>
    {% elsif value == 'REJECTED' %}
      <span style="background-color:#dc2626;color:#ffffff;padding:2px 8px;border-radius:4px;font-weight:600;font-size:11px;">{{ value }}</span>
    {% else %}
      <span style="background-color:#64748b;color:#ffffff;padding:2px 8px;border-radius:4px;font-weight:600;font-size:11px;">{{ value }}</span>
    {% endif %} ;;
  }

  # --- 3. Measures ---
  measure: proposals_count {
    type: count
    group_label: "Proposal Measures"
    label: "Total IAM Proposals"
    value_format_name: decimal_0
    drill_fields: []
    link: {
      label: "Inspect IAM Proposals Queue (Grid)"
      url: "@{VIZ_GRID_TABLE}{{ link }}&fields=dim_gemini_agent_iam_proposals.proposal_id,dim_gemini_agent_iam_proposals.agent_id,dim_gemini_agent_iam_proposals.member_type,dim_gemini_agent_iam_proposals.member_email,dim_gemini_agent_iam_proposals.role_display_name,dim_gemini_agent_iam_proposals.proposal_state,dim_gemini_agent_iam_proposals.created_time&sorts=dim_gemini_agent_iam_proposals.created_time+desc&limit=50&vis_config={{ vis_config | encode_uri }}&toggle=dat,pik,vis"
    }
  }

  measure: active_proposals_count {
    type: count
    group_label: "Proposal Measures"
    label: "Active Pending Proposals"
    filters: [proposal_state: "ACTIVE"]
    value_format_name: decimal_0
  }

  measure: approved_proposals_count {
    type: count
    group_label: "Proposal Measures"
    label: "Approved Proposals"
    filters: [proposal_state: "APPROVED"]
    value_format_name: decimal_0
  }

  measure: rejected_proposals_count {
    type: count
    group_label: "Proposal Measures"
    label: "Rejected Proposals"
    filters: [proposal_state: "REJECTED"]
    value_format_name: decimal_0
  }
}
