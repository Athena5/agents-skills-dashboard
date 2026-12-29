# =============================================================================
# Raw View: view_usage_audit_interactions
# 1:1 physical mapping to production/sql/02_fct_agent_invocations.sql
# =============================================================================

view: view_usage_audit_interactions {
  sql_table_name: `@{GCP_PROJECT_ID}.@{BQ_DATASET_ID}.view_usage_audit_interactions` ;;

  dimension: event_id {
    primary_key: yes
    type: string
    sql: ${TABLE}.event_id ;;
  }

  dimension: agent_id {
    type: string
    sql: ${TABLE}.agent_id ;;
  }

  dimension: assist_token {
    type: string
    sql: ${TABLE}.assist_token ;;
  }

  dimension: citation_count {
    type: number
    sql: ${TABLE}.citation_count ;;
  }

  dimension: connector_tool {
    type: string
    sql: ${TABLE}.connector_tool ;;
  }

  dimension: connector_type {
    type: string
    sql: ${TABLE}.connector_type ;;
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

  dimension: execution_status {
    type: string
    sql: ${TABLE}.execution_status ;;
  }

  dimension: file_activity_count {
    type: number
    sql: ${TABLE}.file_activity_count ;;
  }

  dimension: grounding_confidence_score {
    type: number
    sql: ${TABLE}.grounding_confidence_score ;;
  }

  dimension: has_safety_or_error_flag {
    type: yesno
    sql: ${TABLE}.has_safety_or_error_flag ;;
  }

  dimension: ignore_jail_breaking_query {
    type: yesno
    sql: ${TABLE}.ignore_jail_breaking_query ;;
  }

  dimension: input_modality {
    type: string
    sql: ${TABLE}.input_modality ;;
  }

  dimension: input_tokens {
    type: number
    sql: ${TABLE}.input_tokens ;;
  }

  dimension: invoking_user_domain {
    type: string
    sql: ${TABLE}.invoking_user_domain ;;
  }

  dimension: invoking_user_email {
    type: string
    sql: ${TABLE}.invoking_user_email ;;
  }

  dimension: is_sensitive_logging_elided {
    type: yesno
    sql: ${TABLE}.is_sensitive_logging_elided ;;
  }

  dimension: mention_mode {
    type: string
    sql: ${TABLE}.mention_mode ;;
  }

  dimension: method_name {
    type: string
    sql: ${TABLE}.method_name ;;
  }

  dimension: model_name {
    type: string
    sql: ${TABLE}.model_name ;;
  }

  dimension: output_tokens {
    type: number
    sql: ${TABLE}.output_tokens ;;
  }

  dimension: reasoning_tokens {
    type: number
    sql: ${TABLE}.reasoning_tokens ;;
  }

  dimension: revision_id {
    type: string
    sql: ${TABLE}.revision_id ;;
  }

  dimension: rpc_status_code {
    type: number
    sql: ${TABLE}.rpc_status_code ;;
  }

  dimension: service_label {
    type: string
    sql: ${TABLE}.service_label ;;
  }

  dimension: service_name {
    type: string
    sql: ${TABLE}.service_name ;;
  }

  dimension: service_reply_text {
    type: string
    sql: ${TABLE}.service_reply_text ;;
  }

  dimension: session_id {
    type: string
    sql: ${TABLE}.session_id ;;
  }

  dimension: tool_count {
    type: number
    sql: ${TABLE}.tool_count ;;
  }

  dimension: total_tokens {
    type: number
    sql: ${TABLE}.total_tokens ;;
  }

  dimension: trace {
    type: string
    sql: ${TABLE}.trace ;;
  }

  dimension: user_feedback_rating {
    type: string
    sql: ${TABLE}.user_feedback_rating ;;
  }

  dimension: user_query_text {
    type: string
    sql: ${TABLE}.user_query_text ;;
  }
}
