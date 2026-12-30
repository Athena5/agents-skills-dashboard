# =============================================================================
# Raw View: fct_skill_invocations
# 1:1 physical mapping to production/sql/03_fct_skill_invocations.sql
# =============================================================================

view: fct_skill_invocations {
  sql_table_name: `@{GCP_PROJECT_ID}.@{BQ_DATASET_ID}.fct_skill_invocations` ;;

  dimension: skill_event_id {
    primary_key: yes
    type: string
    sql: ${TABLE}.skill_event_id ;;
  }

  dimension: assist_token {
    type: string
    sql: ${TABLE}.assist_token ;;
  }

  dimension: candidate_skills_offered_count {
    type: number
    sql: ${TABLE}.candidate_skills_offered_count ;;
  }

  dimension: engine_id {
    type: string
    sql: ${TABLE}.engine_id ;;
  }

  dimension_group: event {
    type: time
    timeframes: [date, week, month, day_of_week]
    datatype: date
    sql: ${TABLE}.event_date ;;
  }

  dimension_group: event_ts {
    type: time
    timeframes: [raw, time, date, week, month, hour_of_day]
    sql: ${TABLE}.event_timestamp ;;
  }

  dimension: invoking_user_domain {
    type: string
    sql: ${TABLE}.invoking_user_domain ;;
  }

  dimension: invoking_user_email {
    type: string
    sql: ${TABLE}.invoking_user_email ;;
  }

  dimension: selection_mode {
    type: string
    sql: ${TABLE}.selection_mode ;;
  }

  dimension: skill_activity_type {
    type: string
    sql: ${TABLE}.skill_activity_type ;;
  }

  dimension: skill_author_email {
    type: string
    sql: ${TABLE}.skill_author_email ;;
  }

  dimension: skill_display_name {
    type: string
    sql: ${TABLE}.skill_display_name ;;
  }

  dimension: skill_id {
    type: string
    sql: ${TABLE}.skill_id ;;
  }

  dimension: telemetry_source {
    type: string
    sql: ${TABLE}.telemetry_source ;;
  }

  dimension: trace {
    type: string
    sql: ${TABLE}.trace ;;
  }
}
