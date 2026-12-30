# =============================================================================
# Raw View: view_ge_user_metrics_export_harmonized
# 1:1 physical mapping to production/sql/06_fct_ge_user_metrics_export_view.sql
# =============================================================================

view: view_ge_user_metrics_export_harmonized {
  sql_table_name: `@{GCP_PROJECT_ID}.@{BQ_DATASET_ID}.view_ge_user_metrics_export_harmonized` ;;

  dimension: metric_row_id {
    primary_key: yes
    type: string
    sql: ${TABLE}.metric_row_id ;;
  }

  dimension: active_status {
    type: string
    sql: ${TABLE}.active_status ;;
  }

  dimension: agent_active_user_count {
    type: number
    sql: ${TABLE}.agent_active_user_count ;;
  }

  dimension: agent_category {
    type: string
    sql: ${TABLE}.agent_category ;;
  }

  dimension: agent_description {
    type: string
    sql: ${TABLE}.agent_description ;;
  }

  dimension: agent_display_name {
    type: string
    sql: ${TABLE}.agent_display_name ;;
  }

  dimension: agent_id {
    type: string
    sql: ${TABLE}.agent_id ;;
  }

  dimension: agent_owner_email {
    type: string
    sql: ${TABLE}.agent_owner_email ;;
  }

  dimension: agent_ownership {
    type: string
    sql: ${TABLE}.agent_ownership ;;
  }

  dimension: agent_session_count {
    type: number
    sql: ${TABLE}.agent_session_count ;;
  }

  dimension: agent_type {
    type: string
    sql: ${TABLE}.agent_type ;;
  }

  dimension: daily_active_user_count {
    type: number
    sql: ${TABLE}.daily_active_user_count ;;
  }

  dimension: days_since_last_active {
    type: number
    sql: ${TABLE}.days_since_last_active ;;
  }

  dimension_group: derived_last_active {
    type: time
    timeframes: [date, week, month]
    datatype: date
    sql: ${TABLE}.derived_last_active_date ;;
  }

  dimension: device_type {
    type: string
    sql: ${TABLE}.device_type ;;
  }

  dimension: engine_id {
    type: string
    sql: ${TABLE}.engine_id ;;
  }

  dimension: feedback_dislike_count {
    type: number
    sql: ${TABLE}.feedback_dislike_count ;;
  }

  dimension: feedback_like_count {
    type: number
    sql: ${TABLE}.feedback_like_count ;;
  }

  dimension: is_aggregate_surface_row {
    type: yesno
    sql: ${TABLE}.is_aggregate_surface_row ;;
  }

  dimension: is_user_level_row {
    type: yesno
    sql: ${TABLE}.is_user_level_row ;;
  }

  dimension_group: metrics {
    type: time
    timeframes: [date, week, month, day_of_week]
    datatype: date
    sql: ${TABLE}.metrics_date ;;
  }

  dimension: monthly_active_user_count {
    type: number
    sql: ${TABLE}.monthly_active_user_count ;;
  }

  dimension: product_line {
    type: string
    sql: ${TABLE}.product_line ;;
  }

  dimension: project_number {
    type: number
    sql: ${TABLE}.project_number ;;
  }

  dimension: reclamation_recommended_flag {
    type: yesno
    sql: ${TABLE}.reclamation_recommended_flag ;;
  }

  dimension: seats_assigned {
    type: number
    sql: ${TABLE}.seats_assigned ;;
  }

  dimension: seats_claimed {
    type: number
    sql: ${TABLE}.seats_claimed ;;
  }

  dimension: seats_purchased {
    type: number
    sql: ${TABLE}.seats_purchased ;;
  }

  dimension: surface {
    type: string
    sql: ${TABLE}.surface ;;
  }

  dimension: user_domain {
    type: string
    sql: ${TABLE}.user_domain ;;
  }

  dimension: user_email_id {
    type: string
    sql: ${TABLE}.user_email_id ;;
  }

  dimension: user_first_party_agent_message_count {
    type: number
    sql: ${TABLE}.user_first_party_agent_message_count ;;
  }

  dimension_group: user_last_active {
    type: time
    timeframes: [raw, time, date, week, month]
    sql: ${TABLE}.user_last_active_timestamp ;;
  }

  dimension: user_third_party_agent_message_count {
    type: number
    sql: ${TABLE}.user_third_party_agent_message_count ;;
  }

  dimension: user_total_message_count {
    type: number
    sql: ${TABLE}.user_total_message_count ;;
  }

  dimension: weekly_active_user_count {
    type: number
    sql: ${TABLE}.weekly_active_user_count ;;
  }
}
