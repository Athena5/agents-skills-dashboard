include: "/views/raw/dim_gemini_agent_permissions.view.lkml"

# =============================================================================
# Refined View: +dim_gemini_agent_permissions
# Granular Member Type and IAM Role (Agent Owner, Agent User, Agent Editor,
# Agent Viewer) analytics and drill paths.
# =============================================================================

view: +dim_gemini_agent_permissions {
  # --- 1. Keys ---
  dimension: permission_id {
    group_label: "01 IAM Identity"
    label: "Permission Binding ID"
  }

  dimension: agent_id {
    group_label: "01 IAM Identity"
    label: "Agent / Skill ID"
  }

  # --- 2. Dimensions ---
  dimension: resource_category {
    group_label: "01 IAM Identity"
    label: "Resource Category"
  }

  dimension: member_type {
    group_label: "02 Principal & Role"
    label: "Member Type"
    description: "Normalized IAM principal type: USER, GROUP, DOMAIN, SERVICE_ACCOUNT, WORKFORCE_POOL, or ALL_USERS."
  }

  dimension: member_email {
    group_label: "02 Principal & Role"
    label: "Member Principal / Email"
    description: "Individual user email, Google Group, domain, or principal identifier."
  }

  dimension: role_display_name {
    group_label: "02 Principal & Role"
    label: "Role (Display Name)"
    description: "Human-readable role: Agent Owner, Agent User, Agent Editor, Agent Viewer, or Agent Admin."
  }

  dimension: role_name {
    group_label: "02 Principal & Role"
    label: "IAM Role (Raw)"
    description: "Full Google Cloud IAM role string (e.g., roles/discoveryengine.agentOwner)."
  }

  dimension: role_badge {
    type: string
    group_label: "02 Principal & Role"
    label: "Role (Badge)"
    description: "Color-coded role badge for IAM governance tables."
    sql: ${role_display_name} ;;
    html: {% if value == 'Agent Owner' or value == 'Agent Admin' %}
      <span style="background-color:#7c3aed;color:#ffffff;padding:2px 8px;border-radius:4px;font-weight:600;font-size:11px;">{{ value }}</span>
    {% elsif value == 'Agent Editor' %}
      <span style="background-color:#2563eb;color:#ffffff;padding:2px 8px;border-radius:4px;font-weight:600;font-size:11px;">{{ value }}</span>
    {% elsif value == 'Agent User' %}
      <span style="background-color:#16a34a;color:#ffffff;padding:2px 8px;border-radius:4px;font-weight:600;font-size:11px;">{{ value }}</span>
    {% else %}
      <span style="background-color:#64748b;color:#ffffff;padding:2px 8px;border-radius:4px;font-weight:600;font-size:11px;">{{ value }}</span>
    {% endif %} ;;
  }

  # --- 3. Measures ---
  measure: permission_bindings_count {
    type: count
    group_label: "IAM Measures"
    label: "IAM Role Bindings Count"
    description: "Total flattened IAM role-member bindings."
    value_format_name: decimal_0
    drill_fields: []
    link: {
      label: "Breakdown by Role & Member Type (Column)"
      url: "@{VIZ_COLUMN_CHART}{{ link }}&fields=dim_gemini_agent_permissions.role_display_name,dim_gemini_agent_permissions.member_type,dim_gemini_agent_permissions.permission_bindings_count&pivots=dim_gemini_agent_permissions.member_type&limit=20&vis_config={{ vis_config | encode_uri }}&toggle=dat,pik,vis"
    }
    link: {
      label: "Inspect IAM Access Matrix (Grid)"
      url: "@{VIZ_GRID_TABLE}{{ link }}&fields=dim_gemini_agent_permissions.agent_id,dim_gemini_agent_permissions.member_type,dim_gemini_agent_permissions.member_email,dim_gemini_agent_permissions.role_display_name,dim_gemini_agent_permissions.granted_time&limit=100&vis_config={{ vis_config | encode_uri }}&toggle=dat,pik,vis"
    }
  }

  measure: distinct_shared_principals_count {
    type: count_distinct
    group_label: "IAM Measures"
    label: "Distinct Shared Principals"
    sql: ${member_email} ;;
    value_format_name: decimal_0
  }

  measure: agent_owner_bindings_count {
    type: count
    group_label: "IAM Measures"
    label: "Agent Owner Bindings"
    filters: [role_display_name: "Agent Owner"]
    value_format_name: decimal_0
  }

  measure: agent_user_bindings_count {
    type: count
    group_label: "IAM Measures"
    label: "Agent User Bindings"
    filters: [role_display_name: "Agent User"]
    value_format_name: decimal_0
  }

  measure: broad_access_bindings_count {
    type: count
    group_label: "IAM Measures"
    label: "Domain / All-Users Bindings"
    filters: [member_type: "DOMAIN,ALL_USERS"]
    value_format_name: decimal_0
  }

  measure: distinct_permission_ids_count {
    hidden: yes
    type: count_distinct
    sql: ${permission_id} ;;
  }
}
