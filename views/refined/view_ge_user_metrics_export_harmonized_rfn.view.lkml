include: "/views/raw/view_ge_user_metrics_export_harmonized.view.lkml"

# =============================================================================
# Refined View: +view_ge_user_metrics_export_harmonized
# Powers Dashboard GE 01 (User-Level Metrics & Seat License Reclamation Hub).
# Enforces surface IS NULL (`is_aggregate_surface_row = yes`) on aggregate
# totals to prevent multi-surface double-counting.
# =============================================================================

view: +view_ge_user_metrics_export_harmonized {
  # --- 1. Keys ---
  dimension: metric_row_id {
    hidden: yes
  }

  # --- 2. Dimensions ---
  dimension: engine_id {
    group_label: "01 Engine & Product"
    label: "Engine ID"
  }

  dimension: product_line {
    group_label: "01 Engine & Product"
    label: "Product Line"
  }

  dimension: surface {
    group_label: "01 Engine & Product"
    label: "Client Surface (NULL = Aggregate Total)"
  }

  dimension: user_email_id {
    group_label: "02 User Identity"
    label: "User Email"
  }

  dimension: user_domain {
    group_label: "02 User Identity"
    label: "User Email Domain"
  }

  dimension: active_status {
    group_label: "03 Engagement & Reclamation"
    label: "Engagement Status (ACTIVE / AT_RISK / CHURNED)"
  }

  dimension: active_status_badge {
    type: string
    group_label: "03 Engagement & Reclamation"
    label: "Engagement Status (Badge)"
    sql: CASE ${active_status}
      WHEN 'ACTIVE' THEN 'ACTIVE'
      WHEN 'AT_RISK' THEN 'AT_RISK'
      WHEN 'CHURNED' THEN 'CHURNED (RECLAIM)'
      ELSE 'AGGREGATE'
    END ;;
    html: {% if value == 'ACTIVE' %}
      <span style="background-color:#16a34a;color:#ffffff;padding:2px 8px;border-radius:4px;font-weight:600;font-size:11px;">{{ value }}</span>
    {% elsif value == 'AT_RISK' %}
      <span style="background-color:#d97706;color:#ffffff;padding:2px 8px;border-radius:4px;font-weight:600;font-size:11px;">{{ value }}</span>
    {% elsif value == 'CHURNED (RECLAIM)' %}
      <span style="background-color:#dc2626;color:#ffffff;padding:2px 8px;border-radius:4px;font-weight:600;font-size:11px;">{{ value }}</span>
    {% else %}
      <span style="background-color:#64748b;color:#ffffff;padding:2px 8px;border-radius:4px;font-weight:600;font-size:11px;">{{ value }}</span>
    {% endif %} ;;
  }

  dimension: agent_display_name {
    group_label: "04 Agent Slice"
    label: "Agent Display Name"
  }

  dimension: agent_owner_email {
    group_label: "04 Agent Slice"
    label: "Agent Owner Email"
  }

  dimension: user_total_message_count { hidden: yes }
  dimension: user_first_party_agent_message_count { hidden: yes }
  dimension: user_third_party_agent_message_count { hidden: yes }
  dimension: agent_active_user_count { hidden: yes }
  dimension: agent_session_count { hidden: yes }
  dimension: seats_purchased { hidden: yes }
  dimension: seats_claimed { hidden: yes }
  dimension: seats_assigned { hidden: yes }

  # --- 3. Measures ---
  measure: export_rows_count {
    type: count
    group_label: "Adoption Measures"
    label: "Export Snapshot Rows"
    filters: [is_aggregate_surface_row: "yes"]
    value_format_name: decimal_0
  }

  measure: distinct_active_users_count {
    type: count_distinct
    group_label: "Adoption Measures"
    label: "Active Users (surface IS NULL)"
    sql: IF(${is_aggregate_surface_row} AND ${is_user_level_row} AND ${user_total_message_count} > 0, ${user_email_id}, NULL) ;;
    value_format_name: decimal_0
    drill_fields: []
    link: {
      label: "Daily Active User Trend (Line)"
      url: "@{VIZ_LINE_CHART}{{ link }}&fields=view_ge_user_metrics_export_harmonized.metrics_date,view_ge_user_metrics_export_harmonized.distinct_active_users_count&sorts=view_ge_user_metrics_export_harmonized.metrics_date+asc&limit=90&vis_config={{ vis_config | encode_uri }}&toggle=dat,pik,vis"
    }
  }

  measure: distinct_observed_users_count {
    type: count_distinct
    group_label: "Adoption Measures"
    label: "Observed Provisioned Users"
    sql: IF(${is_aggregate_surface_row} AND ${is_user_level_row}, ${user_email_id}, NULL) ;;
    value_format_name: decimal_0
  }

  measure: max_seats_purchased {
    type: max
    group_label: "Seat License Measures"
    label: "Seats Purchased"
    sql: IF(${is_aggregate_surface_row}, ${seats_purchased}, NULL) ;;
    value_format_name: decimal_0
  }

  measure: max_seats_claimed {
    type: max
    group_label: "Seat License Measures"
    label: "Seats Claimed"
    sql: IF(${is_aggregate_surface_row}, ${seats_claimed}, NULL) ;;
    value_format_name: decimal_0
  }

  measure: max_seats_assigned {
    type: max
    group_label: "Seat License Measures"
    label: "Seats Assigned"
    sql: IF(${is_aggregate_surface_row}, ${seats_assigned}, NULL) ;;
    value_format_name: decimal_0
  }

  measure: seat_utilization_rate_pct {
    type: number
    group_label: "Seat License Measures"
    label: "Active Seat Utilization %"
    description: "Active users divided by seats assigned (falling back to seats claimed or observed users)."
    sql: SAFE_DIVIDE(
      ${distinct_active_users_count},
      NULLIF(COALESCE(${max_seats_assigned}, ${max_seats_claimed}, ${distinct_observed_users_count}), 0)) ;;
    value_format_name: percent_1
  }

  measure: total_messages_sum {
    type: sum
    group_label: "Message Volume Measures"
    label: "Total User Messages (surface IS NULL)"
    sql: IF(${is_aggregate_surface_row}, ${user_total_message_count}, 0) ;;
    value_format_name: decimal_0
    drill_fields: []
    link: {
      label: "Top Users by Message Volume (Grid)"
      url: "@{VIZ_GRID_TABLE}{{ link }}&fields=view_ge_user_metrics_export_harmonized.user_email_id,view_ge_user_metrics_export_harmonized.engine_id,view_ge_user_metrics_export_harmonized.total_messages_sum,view_ge_user_metrics_export_harmonized.first_party_messages_sum,view_ge_user_metrics_export_harmonized.third_party_messages_sum&sorts=view_ge_user_metrics_export_harmonized.total_messages_sum+desc&limit=50&vis_config={{ vis_config | encode_uri }}&toggle=dat,pik,vis"
    }
  }

  measure: first_party_messages_sum {
    type: sum
    group_label: "Message Volume Measures"
    label: "1P Built-In Agent Messages"
    sql: IF(${is_aggregate_surface_row}, ${user_first_party_agent_message_count}, 0) ;;
    value_format_name: decimal_0
  }

  measure: third_party_messages_sum {
    type: sum
    group_label: "Message Volume Measures"
    label: "Custom / 2P / 3P Agent Messages"
    sql: IF(${is_aggregate_surface_row}, ${user_third_party_agent_message_count}, 0) ;;
    value_format_name: decimal_0
  }

  measure: custom_agent_message_share_pct {
    type: number
    group_label: "Message Volume Measures"
    label: "Custom / 2P / 3P Agent Message Share %"
    sql: SAFE_DIVIDE(${third_party_messages_sum}, NULLIF(${total_messages_sum}, 0)) ;;
    value_format_name: percent_1
  }

  measure: agent_active_users_30d_sum {
    type: sum
    group_label: "Agent Leaderboard Measures"
    label: "30-Day Active Users (Agents Tab)"
    description: "Per-agent 30-day active user count exported from Gemini Enterprise Analytics (Agents tab leaderboard)."
    sql: IF(${is_aggregate_surface_row}, ${agent_active_user_count}, 0) ;;
    value_format_name: decimal_0
  }

  measure: agent_monthly_chat_sessions_sum {
    type: sum
    group_label: "Agent Leaderboard Measures"
    label: "Monthly Chat Sessions (Agents Tab)"
    description: "Per-agent monthly chat session count exported from Gemini Enterprise Analytics (Agents tab leaderboard)."
    sql: IF(${is_aggregate_surface_row}, ${agent_session_count}, 0) ;;
    value_format_name: decimal_0
  }

  measure: avg_messages_per_active_user {
    type: number
    group_label: "Adoption Measures"
    label: "Avg Messages per Active User"
    sql: SAFE_DIVIDE(${total_messages_sum}, NULLIF(${distinct_active_users_count}, 0)) ;;
    value_format_name: decimal_1
  }

  measure: avg_days_since_last_active {
    type: average
    group_label: "Seat License Measures"
    label: "Avg Days Since Last Active"
    sql: ${days_since_last_active} ;;
    value_format_name: decimal_1
  }

  measure: distinct_reclaimable_seats_count {
    type: count_distinct
    group_label: "Seat License Measures"
    label: "Reclaimable Idle Seats (>=14d Inactive)"
    sql: IF(${is_aggregate_surface_row} AND ${reclamation_recommended_flag}, ${user_email_id}, NULL) ;;
    value_format_name: decimal_0
    drill_fields: []
    link: {
      label: "Inspect Seat Reclamation Queue (Grid)"
      url: "@{VIZ_GRID_TABLE}{{ link }}&fields=view_ge_user_metrics_export_harmonized.user_email_id,view_ge_user_metrics_export_harmonized.engine_id,view_ge_user_metrics_export_harmonized.active_status,view_ge_user_metrics_export_harmonized.avg_days_since_last_active,view_ge_user_metrics_export_harmonized.total_messages_sum&sorts=view_ge_user_metrics_export_harmonized.avg_days_since_last_active+desc&limit=50&vis_config={{ vis_config | encode_uri }}&toggle=dat,pik,vis"
    }
  }

  measure: estimated_reclaimable_monthly_spend_usd {
    type: number
    group_label: "Seat License Measures"
    label: "Estimated Reclaimable Monthly License Spend (USD)"
    description: "Reclaimable idle seats multiplied by configurable monthly_seat_price_usd parameter."
    sql: ${distinct_reclaimable_seats_count} * {% parameter monthly_seat_price_usd %} ;;
    value_format_name: usd_0
  }

  # --- 4. Parameters ---
  parameter: monthly_seat_price_usd {
    type: number
    label: "Monthly Seat License Price (USD)"
    description: "Configurable seat list/contract unit price for reclamation FinOps sizing."
    default_value: "30"
  }
}
