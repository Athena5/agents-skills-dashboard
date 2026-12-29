# =============================================================================
# Raw View: dim_gemini_agent_catalog
# 1:1 physical mapping to production/sql/01_dim_agent_catalog_and_permissions.sql
# =============================================================================

view: dim_gemini_agent_catalog {
  sql_table_name: `@{GCP_PROJECT_ID}.@{BQ_DATASET_ID}.dim_gemini_agent_catalog` ;;

  dimension: agent_id {
    primary_key: yes
    type: string
    sql: ${TABLE}.agent_id ;;
  }

  dimension: active_revision_id {
    type: string
    sql: ${TABLE}.active_revision_id ;;
  }

  dimension: agent_origin {
    type: string
    sql: ${TABLE}.agent_origin ;;
  }

  dimension: agent_sharing_state {
    type: string
    sql: ${TABLE}.agent_sharing_state ;;
  }

  dimension: agent_state {
    type: string
    sql: ${TABLE}.agent_state ;;
  }

  dimension: agent_type {
    type: string
    sql: ${TABLE}.agent_type ;;
  }

  dimension: author_domain {
    type: string
    sql: ${TABLE}.author_domain ;;
  }

  dimension: author_email {
    type: string
    sql: ${TABLE}.author_email ;;
  }

  dimension: catalog_source {
    type: string
    sql: ${TABLE}.catalog_source ;;
  }

  dimension_group: created {
    type: time
    timeframes: [raw, time, date, week, month, year]
    sql: ${TABLE}.created_time ;;
  }

  dimension_group: created_cal {
    type: time
    timeframes: [date, week, month, year]
    datatype: date
    sql: ${TABLE}.created_date ;;
  }

  dimension: description {
    type: string
    sql: ${TABLE}.description ;;
  }

  dimension: display_name {
    type: string
    sql: ${TABLE}.display_name ;;
  }

  dimension: engine_id {
    type: string
    sql: ${TABLE}.engine_id ;;
  }

  dimension: has_active_iam_proposals {
    type: yesno
    sql: ${TABLE}.has_active_iam_proposals ;;
  }

  dimension_group: last_synced {
    type: time
    timeframes: [raw, time, date]
    sql: ${TABLE}.last_synced_at ;;
  }

  dimension_group: last_updated {
    type: time
    timeframes: [raw, time, date, week, month, year]
    sql: ${TABLE}.last_updated_time ;;
  }

  dimension_group: last_updated_cal {
    type: time
    timeframes: [date, week, month, year]
    datatype: date
    sql: ${TABLE}.last_updated_date ;;
  }

  dimension: observability_enabled {
    type: yesno
    sql: ${TABLE}.observability_enabled ;;
  }

  dimension: owner_display_name {
    type: string
    sql: ${TABLE}.owner_display_name ;;
  }

  dimension: rejection_reason {
    type: string
    sql: ${TABLE}.rejection_reason ;;
  }

  dimension: resource_category {
    type: string
    sql: ${TABLE}.resource_category ;;
  }

  dimension: resource_name {
    type: string
    sql: ${TABLE}.resource_name ;;
  }

  dimension: review_pending_state {
    type: string
    sql: ${TABLE}.review_pending_state ;;
  }

  dimension: sensitive_logging_enabled {
    type: yesno
    sql: ${TABLE}.sensitive_logging_enabled ;;
  }

  dimension: sharing_config_scope {
    type: string
    sql: ${TABLE}.sharing_config_scope ;;
  }

  dimension: suspension_reason {
    type: string
    sql: ${TABLE}.suspension_reason ;;
  }

  dimension: user_principal_logging_enabled {
    type: yesno
    sql: ${TABLE}.user_principal_logging_enabled ;;
  }
}
