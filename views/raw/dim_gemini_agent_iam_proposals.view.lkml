# =============================================================================
# Raw View: dim_gemini_agent_iam_proposals
# 1:1 physical mapping to production/sql/01_dim_agent_catalog_and_permissions.sql
# =============================================================================

view: dim_gemini_agent_iam_proposals {
  sql_table_name: `@{GCP_PROJECT_ID}.@{BQ_DATASET_ID}.dim_gemini_agent_iam_proposals` ;;

  dimension: proposal_id {
    primary_key: yes
    type: string
    sql: ${TABLE}.proposal_id ;;
  }

  dimension: agent_id {
    type: string
    sql: ${TABLE}.agent_id ;;
  }

  dimension_group: close {
    type: time
    timeframes: [raw, time, date, week, month]
    sql: ${TABLE}.close_time ;;
  }

  dimension_group: created {
    type: time
    timeframes: [raw, time, date, week, month]
    sql: ${TABLE}.created_time ;;
  }

  dimension_group: expire {
    type: time
    timeframes: [raw, time, date]
    sql: ${TABLE}.expire_time ;;
  }

  dimension_group: last_synced {
    type: time
    timeframes: [raw, time, date]
    sql: ${TABLE}.last_synced_at ;;
  }

  dimension: member_email {
    type: string
    sql: ${TABLE}.member_email ;;
  }

  dimension: member_type {
    type: string
    sql: ${TABLE}.member_type ;;
  }

  dimension: principal {
    type: string
    sql: ${TABLE}.principal ;;
  }

  dimension: proposal_state {
    type: string
    sql: ${TABLE}.proposal_state ;;
  }

  dimension: rejection_reason {
    type: string
    sql: ${TABLE}.rejection_reason ;;
  }

  dimension: role_display_name {
    type: string
    sql: ${TABLE}.role_display_name ;;
  }

  dimension: role_name {
    type: string
    sql: ${TABLE}.role_name ;;
  }
}
