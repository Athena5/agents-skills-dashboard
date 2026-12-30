# =============================================================================
# Raw View: fct_ge_bq_slot_cost_attribution
# 1:1 physical mapping to production/sql/05_fct_bq_slot_cost_attribution.sql
# =============================================================================

view: fct_ge_bq_slot_cost_attribution {
  sql_table_name: `@{GCP_PROJECT_ID}.@{BQ_DATASET_ID}.fct_ge_bq_slot_cost_attribution` ;;

  dimension: job_id {
    primary_key: yes
    type: string
    sql: ${TABLE}.job_id ;;
  }

  dimension: allocated_slot_usd {
    type: number
    sql: ${TABLE}.allocated_slot_usd ;;
  }

  dimension: allocated_token_sku_usd {
    type: number
    sql: ${TABLE}.allocated_token_sku_usd ;;
  }

  dimension: bq_job_outcome {
    type: string
    sql: ${TABLE}.bq_job_outcome ;;
  }

  dimension: cache_hit {
    type: yesno
    sql: ${TABLE}.cache_hit ;;
  }

  dimension: conversation_id {
    type: string
    sql: ${TABLE}.conversation_id ;;
  }

  dimension: daily_slot_share {
    type: number
    sql: ${TABLE}.daily_slot_share ;;
  }

  dimension: data_agent_id {
    type: string
    sql: ${TABLE}.data_agent_id ;;
  }

  dimension: error_reason {
    type: string
    sql: ${TABLE}.error_reason ;;
  }

  dimension: execution_duration_ms {
    type: number
    sql: ${TABLE}.execution_duration_ms ;;
  }

  dimension: integration_tier {
    type: string
    sql: ${TABLE}.integration_tier ;;
  }

  dimension: is_failed_job {
    type: yesno
    sql: ${TABLE}.is_failed_job ;;
  }

  dimension: is_rls_redacted {
    type: yesno
    sql: ${TABLE}.is_rls_redacted ;;
  }

  dimension_group: job_ts {
    type: time
    timeframes: [raw, time, date, week, month, hour_of_day]
    sql: ${TABLE}.job_timestamp ;;
  }

  dimension: primary_dataset_id {
    type: string
    sql: ${TABLE}.primary_dataset_id ;;
  }

  dimension: primary_table_id {
    type: string
    sql: ${TABLE}.primary_table_id ;;
  }

  dimension: project_id {
    type: string
    sql: ${TABLE}.project_id ;;
  }

  dimension: referenced_table_count {
    type: number
    sql: ${TABLE}.referenced_table_count ;;
  }

  dimension: slot_hours {
    type: number
    sql: ${TABLE}.slot_hours ;;
  }

  dimension: statement_type {
    type: string
    sql: ${TABLE}.statement_type ;;
  }

  dimension: total_bytes_billed {
    type: number
    sql: ${TABLE}.total_bytes_billed ;;
  }

  dimension: total_gigabytes_billed {
    type: number
    sql: ${TABLE}.total_gigabytes_billed ;;
  }

  dimension: total_slot_ms {
    type: number
    sql: ${TABLE}.total_slot_ms ;;
  }

  dimension_group: usage {
    type: time
    timeframes: [date, week, month, day_of_week]
    datatype: date
    sql: ${TABLE}.usage_date ;;
  }

  dimension: user_domain {
    type: string
    sql: ${TABLE}.user_domain ;;
  }

  dimension: user_email {
    type: string
    sql: ${TABLE}.user_email ;;
  }
}
