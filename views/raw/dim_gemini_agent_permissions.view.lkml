# =============================================================================
# Raw View: dim_gemini_agent_permissions
# 1:1 physical mapping to production/sql/01_dim_agent_catalog_and_permissions.sql
# =============================================================================

view: dim_gemini_agent_permissions {
  sql_table_name: `@{GCP_PROJECT_ID}.@{BQ_DATASET_ID}.dim_gemini_agent_permissions` ;;

  dimension: permission_id {
    primary_key: yes
    type: string
    sql: ${TABLE}.permission_id ;;
  }

  dimension: agent_id {
    type: string
    sql: ${TABLE}.agent_id ;;
  }

  dimension_group: granted {
    type: time
    timeframes: [raw, time, date, week, month]
    sql: ${TABLE}.granted_time ;;
  }

  dimension: member_email {
    type: string
    sql: ${TABLE}.member_email ;;
  }

  dimension: member_type {
    type: string
    sql: ${TABLE}.member_type ;;
  }

  dimension: policy_source {
    type: string
    sql: ${TABLE}.policy_source ;;
  }

  dimension: raw_member {
    type: string
    sql: ${TABLE}.raw_member ;;
  }

  dimension: resource_category {
    type: string
    sql: ${TABLE}.resource_category ;;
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
