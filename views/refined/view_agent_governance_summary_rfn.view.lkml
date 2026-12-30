include: "/views/raw/view_agent_governance_summary.view.lkml"

# =============================================================================
# Refined View: +view_agent_governance_summary
# Business logic, governance badges, SAFE_DIVIDE KPIs, and visual drill links
# covering all low-code Agent & Skills governance requirements.
# =============================================================================

view: +view_agent_governance_summary {
  # --- 1. Keys ---
  dimension: agent_id {
    group_label: "01 Agent & Skill Identity"
    label: "Agent / Skill ID"
    description: "Unique Discovery Engine Agent ID or Skill ID."
  }

  # --- 2. Dimensions ---
  dimension: resource_category {
    group_label: "01 Agent & Skill Identity"
    label: "Resource Category (AGENT / SKILL)"
    description: "Distinguishes Low-Code Agents (AGENT) from Skills (SKILL)."
  }

  dimension: display_name {
    group_label: "01 Agent & Skill Identity"
    label: "Display Name"
    description: "Human-readable name of the Agent or Skill."
  }

  dimension: agent_id_with_name {
    group_label: "01 Agent & Skill Identity"
    label: "Agent / Skill (ID — Display Name)"
    description: "Combined identifier and display name for readable charts."
  }

  dimension: description {
    group_label: "01 Agent & Skill Identity"
    label: "Description"
    description: "System prompt or functional description of the Agent or Skill."
  }

  dimension: engine_id {
    group_label: "01 Agent & Skill Identity"
    label: "Engine ID"
    description: "Parent Gemini Enterprise Engine (App) ID."
  }

  dimension: agent_type {
    group_label: "02 Lifecycle & Review State"
    label: "Agent / Skill Type"
    description: "Builder or resource type (AGENT_DESIGNER, LOW_CODE, WORKFLOW_AGENT, SKILL_AGENT, REGISTRY_SKILL, ADK, A2A)."
  }

  dimension: agent_origin {
    group_label: "02 Lifecycle & Review State"
    label: "Origin (USER / ORGANIZATION / GOOGLE)"
    description: "Origin classification from AgentService.GetAgentView."
  }

  dimension: agent_state {
    group_label: "02 Lifecycle & Review State"
    label: "Agent State"
    description: "Lifecycle operational state (ENABLED, PRIVATE, DISABLED, SUSPENDED, CONFIGURED, ACTIVE)."
  }

  dimension: agent_state_badge {
    type: string
    group_label: "02 Lifecycle & Review State"
    label: "Agent State (Badge)"
    description: "Color-coded status badge for operational Agent / Skill state."
    sql: CASE ${agent_state}
      WHEN 'ENABLED' THEN 'ENABLED'
      WHEN 'ACTIVE' THEN 'ACTIVE'
      WHEN 'PRIVATE' THEN 'PRIVATE'
      WHEN 'CONFIGURED' THEN 'CONFIGURED'
      WHEN 'DISABLED' THEN 'DISABLED'
      WHEN 'SUSPENDED' THEN 'SUSPENDED'
      ELSE COALESCE(${agent_state}, 'UNKNOWN')
    END ;;
    html: {% if value == 'ENABLED' or value == 'ACTIVE' %}
      <span style="background-color:#16a34a;color:#ffffff;padding:2px 8px;border-radius:4px;font-weight:600;font-size:11px;">{{ value }}</span>
    {% elsif value == 'PRIVATE' or value == 'CONFIGURED' %}
      <span style="background-color:#64748b;color:#ffffff;padding:2px 8px;border-radius:4px;font-weight:600;font-size:11px;">{{ value }}</span>
    {% elsif value == 'DISABLED' %}
      <span style="background-color:#d97706;color:#ffffff;padding:2px 8px;border-radius:4px;font-weight:600;font-size:11px;">{{ value }}</span>
    {% else %}
      <span style="background-color:#dc2626;color:#ffffff;padding:2px 8px;border-radius:4px;font-weight:600;font-size:11px;">{{ value }}</span>
    {% endif %} ;;
  }

  dimension: review_pending_state {
    group_label: "02 Lifecycle & Review State"
    label: "Review Pending State"
    description: "Governance approval status: PENDING_REVIEW, APPROVED, REJECTED, or NONE."
  }

  dimension: review_pending_state_badge {
    type: string
    group_label: "02 Lifecycle & Review State"
    label: "Review Pending State (Badge)"
    description: "Color-coded badge for governance review state."
    sql: CASE ${review_pending_state}
      WHEN 'APPROVED' THEN 'APPROVED'
      WHEN 'PENDING_REVIEW' THEN 'PENDING REVIEW'
      WHEN 'REJECTED' THEN 'REJECTED'
      ELSE 'NONE (PRIVATE)'
    END ;;
    html: {% if value == 'APPROVED' %}
      <span style="background-color:#16a34a;color:#ffffff;padding:2px 8px;border-radius:4px;font-weight:600;font-size:11px;">{{ value }}</span>
    {% elsif value == 'PENDING REVIEW' %}
      <span style="background-color:#d97706;color:#ffffff;padding:2px 8px;border-radius:4px;font-weight:600;font-size:11px;">{{ value }}</span>
    {% elsif value == 'REJECTED' %}
      <span style="background-color:#dc2626;color:#ffffff;padding:2px 8px;border-radius:4px;font-weight:600;font-size:11px;">{{ value }}</span>
    {% else %}
      <span style="background-color:#64748b;color:#ffffff;padding:2px 8px;border-radius:4px;font-weight:600;font-size:11px;">{{ value }}</span>
    {% endif %} ;;
  }

  dimension: agent_sharing_state {
    group_label: "02 Lifecycle & Review State"
    label: "Agent Sharing State (AgentView)"
    description: "Native AgentView.agent_sharing_state enum (NOT_SHARED, PENDING, SHARED, REJECTED)."
  }

  dimension: sharing_config_scope {
    group_label: "02 Lifecycle & Review State"
    label: "Sharing Config Scope"
    description: "Agent.sharingConfig.scope: PRIVATE, RESTRICTED, or ALL_USERS."
  }

  dimension: author_email {
    group_label: "03 Author & Ownership"
    label: "Author Email"
    description: "Corporate email of the Agent or Skill creator (resolved via GetAgentView.owner_user_principal or IAM owner)."
  }

  dimension: author_domain {
    group_label: "03 Author & Ownership"
    label: "Author Email Domain"
    description: "Domain suffix extracted from author_email."
  }

  dimension: owner_display_name {
    group_label: "03 Author & Ownership"
    label: "Owner Display Name"
    description: "Human-readable name of the resource owner."
  }

  dimension_group: created_cal {
    group_label: "04 Lifecycle Dates"
    label: "Created"
    description: "Calendar date when the Agent or Skill was created."
  }

  dimension_group: last_updated_cal {
    group_label: "04 Lifecycle Dates"
    label: "Last Updated"
    description: "Calendar date when the Agent or Skill was last modified."
  }

  dimension_group: last_invoked_ts {
    group_label: "04 Lifecycle Dates"
    label: "Last Invoked"
    description: "Most recent UTC invocation timestamp."
  }

  dimension: member_types_list {
    group_label: "05 IAM Sharing & Roles"
    label: "Member Types"
    description: "Comma-separated distinct IAM member types (USER, GROUP, DOMAIN, SERVICE_ACCOUNT, WORKFORCE_POOL, ALL_USERS)."
  }

  dimension: roles_summary {
    group_label: "05 IAM Sharing & Roles"
    label: "Roles (Agent Owner / Agent User / Editor / Viewer)"
    description: "Comma-separated distinct IAM role labels assigned to this resource."
  }

  dimension: sharing_distribution_bucket {
    group_label: "05 IAM Sharing & Roles"
    label: "Sharing Breadth Tier"
    description: "Solo (<=1 member), Team (2-10 members), or Broad Enterprise (10+ members / ALL_USERS)."
  }

  dimension: shelfware_status_badge {
    type: string
    group_label: "06 Governance Risk Flags"
    label: "Governance & Shelfware Status (Badge)"
    description: "Color-coded triage badge combining pending review, oversharing, and shelfware risk."
    sql: CASE
      WHEN ${review_pending_state} = 'PENDING_REVIEW' AND ${total_shared_members} >= 10 THEN 'HIGH-REACH PENDING REVIEW'
      WHEN ${has_oversharing_risk} THEN 'OVERSHARING RISK'
      WHEN ${is_stale_60d} THEN 'STALE (>60D UNUSED)'
      WHEN ${is_shelfware_risk} THEN 'SHELFWARE (>30D UNUSED)'
      WHEN ${is_unused_orphan} THEN 'UNUSED (0 CALLS)'
      ELSE 'ACTIVE PRODUCTION'
    END ;;
    html: {% if value == 'HIGH-REACH PENDING REVIEW' or value == 'OVERSHARING RISK' %}
      <span style="background-color:#dc2626;color:#ffffff;padding:2px 8px;border-radius:4px;font-weight:600;font-size:11px;">{{ value }}</span>
    {% elsif value == 'STALE (>60D UNUSED)' or value == 'SHELFWARE (>30D UNUSED)' %}
      <span style="background-color:#d97706;color:#ffffff;padding:2px 8px;border-radius:4px;font-weight:600;font-size:11px;">{{ value }}</span>
    {% elsif value == 'UNUSED (0 CALLS)' %}
      <span style="background-color:#64748b;color:#ffffff;padding:2px 8px;border-radius:4px;font-weight:600;font-size:11px;">{{ value }}</span>
    {% else %}
      <span style="background-color:#16a34a;color:#ffffff;padding:2px 8px;border-radius:4px;font-weight:600;font-size:11px;">{{ value }}</span>
    {% endif %} ;;
  }

  # Hide raw numeric backing columns aggregated by measures below
  dimension: agent_invocations { hidden: yes }
  dimension: invocations_last_30d { hidden: yes }
  dimension: distinct_active_users { hidden: yes }
  dimension: active_users_last_30d { hidden: yes }
  dimension: monthly_chat_sessions { hidden: yes }
  dimension: self_invocations { hidden: yes }
  dimension: peer_invocations { hidden: yes }
  dimension: succeeded_invocations { hidden: yes }
  dimension: failed_invocations { hidden: yes }
  dimension: total_input_tokens { hidden: yes }
  dimension: total_output_tokens { hidden: yes }
  dimension: total_reasoning_tokens { hidden: yes }
  dimension: total_shared_members { hidden: yes }
  dimension: shared_users_count { hidden: yes }
  dimension: shared_groups_count { hidden: yes }
  dimension: shared_domains_count { hidden: yes }
  dimension: shared_service_accounts_count { hidden: yes }
  dimension: shared_workforce_pools_count { hidden: yes }
  dimension: owner_role_count { hidden: yes }
  dimension: user_role_count { hidden: yes }
  dimension: editor_role_count { hidden: yes }
  dimension: viewer_role_count { hidden: yes }
  dimension: pending_iam_proposals_count { hidden: yes }

  # --- 3. Measures ---
  measure: total_resources_count {
    type: count
    group_label: "Catalog KPIs"
    label: "Total Agents & Skills"
    description: "Total count of cataloged Agents and Skills."
    value_format_name: decimal_0
    drill_fields: []
    link: {
      label: "Breakdown by Agent / Skill Type (Donut)"
      url: "@{VIZ_PIE_CHART}{{ link }}&fields=view_agent_governance_summary.agent_type,view_agent_governance_summary.total_resources_count&sorts=view_agent_governance_summary.total_resources_count+desc&limit=15&vis_config={{ vis_config | encode_uri }}&toggle=dat,pik,vis"
    }
    link: {
      label: "Inspect Full Catalog Inventory (Grid)"
      url: "@{VIZ_GRID_TABLE}{{ link }}&fields=view_agent_governance_summary.agent_id,view_agent_governance_summary.resource_category,view_agent_governance_summary.display_name,view_agent_governance_summary.agent_type,view_agent_governance_summary.agent_state,view_agent_governance_summary.review_pending_state,view_agent_governance_summary.author_email,view_agent_governance_summary.total_invocations_sum&sorts=view_agent_governance_summary.total_invocations_sum+desc&limit=100&vis_config={{ vis_config | encode_uri }}&toggle=dat,pik,vis"
    }
  }

  measure: total_agents_count {
    type: count
    group_label: "Catalog KPIs"
    label: "Total Low-Code Agents"
    description: "Count of cataloged Agents (resource_category = 'AGENT')."
    filters: [resource_category: "AGENT"]
    value_format_name: decimal_0
    drill_fields: []
    link: {
      label: "View Agent Inventory (Grid)"
      url: "@{VIZ_GRID_TABLE}{{ link }}&fields=view_agent_governance_summary.agent_id,view_agent_governance_summary.display_name,view_agent_governance_summary.agent_type,view_agent_governance_summary.agent_state,view_agent_governance_summary.review_pending_state,view_agent_governance_summary.author_email,view_agent_governance_summary.total_invocations_sum&sorts=view_agent_governance_summary.total_invocations_sum+desc&limit=100&vis_config={{ vis_config | encode_uri }}&toggle=dat,pik,vis"
    }
  }

  measure: total_skills_count {
    type: count
    group_label: "Catalog KPIs"
    label: "Total Skills"
    description: "Count of cataloged Skills (resource_category = 'SKILL')."
    filters: [resource_category: "SKILL"]
    value_format_name: decimal_0
    drill_fields: []
    link: {
      label: "View Skills Inventory (Grid)"
      url: "@{VIZ_GRID_TABLE}{{ link }}&fields=view_agent_governance_summary.agent_id,view_agent_governance_summary.display_name,view_agent_governance_summary.agent_type,view_agent_governance_summary.agent_state,view_agent_governance_summary.review_pending_state,view_agent_governance_summary.author_email,view_agent_governance_summary.total_invocations_sum&sorts=view_agent_governance_summary.total_invocations_sum+desc&limit=100&vis_config={{ vis_config | encode_uri }}&toggle=dat,pik,vis"
    }
  }

  measure: active_creators_count {
    type: count_distinct
    group_label: "Catalog KPIs"
    label: "Distinct Authors"
    description: "Distinct count of non-null Author Emails."
    sql: ${author_email} ;;
    value_format_name: decimal_0
  }

  measure: total_invocations_sum {
    type: sum
    group_label: "Invocation KPIs"
    label: "Total Invocations"
    description: "Sum of runtime invocations across Agents and Skills."
    sql: ${agent_invocations} ;;
    value_format_name: decimal_0
    drill_fields: []
    link: {
      label: "Top 10 Resources by Invocations (Column)"
      url: "@{VIZ_COLUMN_CHART}{{ link }}&fields=view_agent_governance_summary.agent_id_with_name,view_agent_governance_summary.total_invocations_sum&sorts=view_agent_governance_summary.total_invocations_sum+desc&limit=10&vis_config={{ vis_config | encode_uri }}&toggle=dat,pik,vis"
    }
  }

  measure: total_unattributed_invocations_sum {
    type: sum
    group_label: "Invocation KPIs"
    label: "Unattributed / Elided Invocations"
    description: "Invocations where caller principal was redacted (sensitive/userPrincipal logging disabled)."
    sql: GREATEST(${agent_invocations} - ${peer_invocations} - ${self_invocations}, 0) ;;
    value_format_name: decimal_0
  }

  measure: total_invocations_last_30d_sum {
    type: sum
    group_label: "Invocation KPIs"
    label: "Invocations (Last 30d)"
    description: "Sum of runtime invocations in the trailing 30 days."
    sql: ${invocations_last_30d} ;;
    value_format_name: decimal_0
  }

  measure: total_self_invocations_sum {
    type: sum
    group_label: "Invocation KPIs"
    label: "Self-Invocations (Author)"
    description: "Invocations triggered by the resource author."
    sql: ${self_invocations} ;;
    value_format_name: decimal_0
  }

  measure: total_peer_invocations_sum {
    type: sum
    group_label: "Invocation KPIs"
    label: "Peer Invocations (Shared)"
    description: "Invocations triggered by users other than the resource author."
    sql: ${peer_invocations} ;;
    value_format_name: decimal_0
  }

  measure: peer_invocation_share_pct {
    type: number
    group_label: "Invocation KPIs"
    label: "Peer Invocation Share %"
    description: "Share of invocations coming from peers rather than the author."
    sql: SAFE_DIVIDE(${total_peer_invocations_sum}, NULLIF(${total_peer_invocations_sum} + ${total_self_invocations_sum}, 0)) ;;
    value_format_name: percent_1
  }

  measure: distinct_active_users_sum {
    type: sum
    group_label: "Invocation KPIs"
    label: "Active Callers (Sum Across Resources)"
    description: "Sum of distinct active callers across selected Agents / Skills."
    sql: ${distinct_active_users} ;;
    value_format_name: decimal_0
  }

  measure: active_users_last_30d_sum {
    type: sum
    group_label: "Invocation KPIs"
    label: "30-Day Active Users"
    description: "Distinct active users invoking each Agent or Skill in the trailing 30 days (mirrors the Analytics Agents tab leaderboard)."
    sql: ${active_users_last_30d} ;;
    value_format_name: decimal_0
  }

  measure: monthly_chat_sessions_sum {
    type: sum
    group_label: "Invocation KPIs"
    label: "Monthly Chat Sessions (30d)"
    description: "Distinct per-day chat thread sessions per Agent or Skill in the trailing 30 days (mirrors the Analytics Agents tab leaderboard)."
    sql: ${monthly_chat_sessions} ;;
    value_format_name: decimal_0
  }

  measure: succeeded_invocations_sum {
    type: sum
    group_label: "Invocation KPIs"
    label: "Succeeded Invocations"
    sql: ${succeeded_invocations} ;;
    value_format_name: decimal_0
  }

  measure: failed_invocations_sum {
    type: sum
    group_label: "Invocation KPIs"
    label: "Failed Invocations"
    sql: ${failed_invocations} ;;
    value_format_name: decimal_0
  }

  measure: execution_success_rate_pct {
    type: number
    group_label: "Invocation KPIs"
    label: "Execution Success Rate %"
    description: "Percentage of invocations completing with SUCCEEDED status."
    sql: SAFE_DIVIDE(${succeeded_invocations_sum}, NULLIF(${succeeded_invocations_sum} + ${failed_invocations_sum}, 0)) ;;
    value_format_name: percent_1
  }

  measure: active_last_30d_count {
    type: count
    group_label: "Lifecycle & Risk KPIs"
    label: "Active Resources (Last 30d)"
    description: "Count of Agents/Skills with >= 1 invocation in the trailing 30 days."
    filters: [is_active_last_30d: "yes"]
    value_format_name: decimal_0
  }

  measure: active_last_30d_pct {
    type: number
    group_label: "Lifecycle & Risk KPIs"
    label: "Active Rate (Last 30d %)"
    description: "Percentage of cataloged resources invoked at least once in the last 30 days."
    sql: SAFE_DIVIDE(${active_last_30d_count}, NULLIF(${total_resources_count}, 0)) ;;
    value_format_name: percent_1
  }

  measure: unused_orphaned_count {
    type: count
    group_label: "Lifecycle & Risk KPIs"
    label: "Unused / Orphaned (0 Calls)"
    description: "Count of cataloged Agents/Skills with zero invocations."
    filters: [is_unused_orphan: "yes"]
    value_format_name: decimal_0
  }

  measure: shelfware_risk_count {
    type: count
    group_label: "Lifecycle & Risk KPIs"
    label: "Shelfware Risk (>30d & 0 Calls)"
    description: "Count of Agents/Skills older than 30 days with zero invocations."
    filters: [is_shelfware_risk: "yes"]
    value_format_name: decimal_0
  }

  measure: stale_60d_count {
    type: count
    group_label: "Lifecycle & Risk KPIs"
    label: "Stale (>60d & 0 Calls)"
    description: "Count of Agents/Skills older than 60 days with zero invocations."
    filters: [is_stale_60d: "yes"]
    value_format_name: decimal_0
  }

  measure: pending_governance_review_count {
    type: count
    group_label: "Lifecycle & Risk KPIs"
    label: "Pending Governance Review"
    description: "Count of Agents/Skills in PENDING_REVIEW state."
    filters: [review_pending_state: "PENDING_REVIEW"]
    value_format_name: decimal_0
    drill_fields: []
    link: {
      label: "Inspect Pending Review Queue (Grid)"
      url: "@{VIZ_GRID_TABLE}{{ link }}&fields=view_agent_governance_summary.agent_id,view_agent_governance_summary.display_name,view_agent_governance_summary.author_email,view_agent_governance_summary.agent_type,view_agent_governance_summary.review_pending_state,view_agent_governance_summary.pending_iam_proposals_sum,view_agent_governance_summary.total_shared_members_sum&sorts=view_agent_governance_summary.pending_iam_proposals_sum+desc&limit=50&vis_config={{ vis_config | encode_uri }}&toggle=dat,pik,vis"
    }
  }

  measure: oversharing_risk_count {
    type: count
    group_label: "Lifecycle & Risk KPIs"
    label: "Oversharing Risk Count"
    description: "Resources shared with ALL_USERS or DOMAIN while unapproved."
    filters: [has_oversharing_risk: "yes"]
    value_format_name: decimal_0
  }

  measure: observability_enabled_count {
    type: count
    group_label: "Lifecycle & Risk KPIs"
    label: "Observability Enabled Count"
    filters: [observability_enabled: "yes"]
    value_format_name: decimal_0
  }

  measure: observability_coverage_pct {
    type: number
    group_label: "Lifecycle & Risk KPIs"
    label: "Observability Coverage %"
    description: "Percentage of agents with observabilityConfig.observabilityEnabled = true."
    sql: SAFE_DIVIDE(${observability_enabled_count}, NULLIF(${total_resources_count}, 0)) ;;
    value_format_name: percent_1
  }

  measure: total_shared_members_sum {
    type: sum
    group_label: "IAM Sharing KPIs"
    label: "Total Shared Members"
    sql: ${total_shared_members} ;;
    value_format_name: decimal_0
    drill_fields: []
    link: {
      label: "Top 10 Most Shared Resources (Column)"
      url: "@{VIZ_COLUMN_CHART}{{ link }}&fields=view_agent_governance_summary.agent_id_with_name,view_agent_governance_summary.total_shared_members_sum&sorts=view_agent_governance_summary.total_shared_members_sum+desc&limit=10&vis_config={{ vis_config | encode_uri }}&toggle=dat,pik,vis"
    }
  }

  measure: shared_users_sum {
    type: sum
    group_label: "IAM Sharing KPIs"
    label: "Shared Users"
    description: "Count of individual USER IAM principals with access."
    sql: ${shared_users_count} ;;
    value_format_name: decimal_0
  }

  measure: shared_groups_sum {
    type: sum
    group_label: "IAM Sharing KPIs"
    label: "Shared Groups"
    description: "Count of GROUP IAM principals with access."
    sql: ${shared_groups_count} ;;
    value_format_name: decimal_0
  }

  measure: shared_broad_principals_sum {
    type: sum
    group_label: "IAM Sharing KPIs"
    label: "Shared Domains / Pools / SAs"
    description: "Count of DOMAIN, ALL_USERS, WORKFORCE_POOL, and SERVICE_ACCOUNT principals with access."
    sql: ${shared_domains_count} + ${shared_service_accounts_count} + ${shared_workforce_pools_count} ;;
    value_format_name: decimal_0
  }

  measure: owner_role_members_sum {
    type: sum
    group_label: "IAM Sharing KPIs"
    label: "Agent Owner Assignments"
    sql: ${owner_role_count} ;;
    value_format_name: decimal_0
  }

  measure: user_role_members_sum {
    type: sum
    group_label: "IAM Sharing KPIs"
    label: "Agent User Assignments"
    sql: ${user_role_count} ;;
    value_format_name: decimal_0
  }

  measure: editor_role_members_sum {
    type: sum
    group_label: "IAM Sharing KPIs"
    label: "Agent Editor Assignments"
    sql: ${editor_role_count} ;;
    value_format_name: decimal_0
  }

  measure: viewer_role_members_sum {
    type: sum
    group_label: "IAM Sharing KPIs"
    label: "Agent Viewer Assignments"
    sql: ${viewer_role_count} ;;
    value_format_name: decimal_0
  }

  measure: pending_iam_proposals_sum {
    type: sum
    group_label: "IAM Sharing KPIs"
    label: "Active IAM Review Proposals"
    sql: ${pending_iam_proposals_count} ;;
    value_format_name: decimal_0
  }

  measure: total_input_tokens_sum {
    type: sum
    group_label: "Token KPIs"
    label: "Total Input Tokens"
    sql: ${total_input_tokens} ;;
    value_format_name: decimal_0
  }

  measure: total_output_tokens_sum {
    type: sum
    group_label: "Token KPIs"
    label: "Total Output Tokens"
    sql: ${total_output_tokens} ;;
    value_format_name: decimal_0
  }

  measure: total_reasoning_tokens_sum {
    type: sum
    group_label: "Token KPIs"
    label: "Total Reasoning Tokens"
    sql: ${total_reasoning_tokens} ;;
    value_format_name: decimal_0
  }

  measure: distinct_agent_ids_count {
    hidden: yes
    type: count_distinct
    sql: ${agent_id} ;;
  }

  # --- 4. Sets ---
  set: core_governance_fields {
    fields: [
      agent_id,
      resource_category,
      display_name,
      description,
      agent_type,
      agent_state,
      created_cal_date,
      last_updated_cal_date,
      review_pending_state,
      author_email,
      member_types_list,
      roles_summary,
      total_invocations_sum
    ]
  }
}
