include: "/views/raw/fct_gemini_agent_invocations.view.lkml"

# =============================================================================
# Refined View: +fct_gemini_agent_invocations
# Granular runtime agent invocations and trace-joined LLM token consumption.
# =============================================================================

view: +fct_gemini_agent_invocations {
  # --- 1. Keys ---
  dimension: event_id {
    group_label: "01 Invocation Identity"
    label: "Event ID (Cloud Logging insertId)"
  }

  dimension: agent_id {
    group_label: "01 Invocation Identity"
    label: "Invoked Agent ID"
  }

  # --- 2. Dimensions ---
  dimension: invoking_user_email {
    group_label: "02 Caller & Session"
    label: "Invoking User Email"
    description: "Authenticated user IAM principal (NULL when elided)."
  }

  dimension: invoking_user_domain {
    group_label: "02 Caller & Session"
    label: "Invoking User Domain"
  }

  dimension: execution_status {
    group_label: "03 Execution Telemetry"
    label: "Execution Status"
  }

  dimension: model_name {
    group_label: "03 Execution Telemetry"
    label: "Foundation Model"
  }

  dimension: mention_mode {
    group_label: "03 Execution Telemetry"
    label: "Mention Mode"
  }

  dimension: input_modality {
    group_label: "03 Execution Telemetry"
    label: "Input Modality"
  }

  dimension: input_tokens { hidden: yes }
  dimension: output_tokens { hidden: yes }
  dimension: reasoning_tokens { hidden: yes }
  dimension: total_tokens { hidden: yes }

  # --- 3. Measures ---
  measure: invocations_count {
    type: count
    group_label: "Invocation Measures"
    label: "Agent Invocations"
    value_format_name: decimal_0
    drill_fields: []
    link: {
      label: "Daily Invocation Trend (Line)"
      url: "@{VIZ_LINE_CHART}{{ link }}&fields=fct_gemini_agent_invocations.event_date,fct_gemini_agent_invocations.invocations_count&sorts=fct_gemini_agent_invocations.event_date+asc&limit=90&vis_config={{ vis_config | encode_uri }}&toggle=dat,pik,vis"
    }
    link: {
      label: "Inspect Invocation Turns (Grid)"
      url: "@{VIZ_GRID_TABLE}{{ link }}&fields=fct_gemini_agent_invocations.event_ts_time,fct_gemini_agent_invocations.agent_id,fct_gemini_agent_invocations.invoking_user_email,fct_gemini_agent_invocations.execution_status,fct_gemini_agent_invocations.model_name,fct_gemini_agent_invocations.total_tokens_sum&sorts=fct_gemini_agent_invocations.event_ts_time+desc&limit=50&vis_config={{ vis_config | encode_uri }}&toggle=dat,pik,vis"
    }
  }

  measure: distinct_invoking_users_count {
    type: count_distinct
    group_label: "Invocation Measures"
    label: "Distinct Calling Users"
    sql: ${invoking_user_email} ;;
    value_format_name: decimal_0
  }

  measure: succeeded_invocations_count {
    type: count
    group_label: "Invocation Measures"
    label: "Succeeded Invocations"
    filters: [execution_status: "SUCCEEDED"]
    value_format_name: decimal_0
  }

  measure: failed_invocations_count {
    type: count
    group_label: "Invocation Measures"
    label: "Failed Invocations"
    filters: [execution_status: "FAILED"]
    value_format_name: decimal_0
  }

  measure: execution_success_rate_pct {
    type: number
    group_label: "Invocation Measures"
    label: "Execution Success Rate %"
    sql: SAFE_DIVIDE(${succeeded_invocations_count}, NULLIF(${invocations_count}, 0)) ;;
    value_format_name: percent_1
  }

  measure: elided_turns_count {
    type: count
    group_label: "Privacy Measures"
    label: "Elided Sensitive Logging Turns"
    filters: [is_sensitive_logging_elided: "yes"]
    value_format_name: decimal_0
  }

  measure: avg_tool_count {
    type: average
    group_label: "Execution Measures"
    label: "Avg Tools Executed per Turn"
    sql: ${tool_count} ;;
    value_format_name: decimal_2
  }

  measure: total_input_tokens_sum {
    type: sum
    group_label: "Token Measures"
    label: "Total Input Tokens"
    sql: ${input_tokens} ;;
    value_format_name: decimal_0
  }

  measure: total_output_tokens_sum {
    type: sum
    group_label: "Token Measures"
    label: "Total Output Tokens"
    sql: ${output_tokens} ;;
    value_format_name: decimal_0
  }

  measure: total_reasoning_tokens_sum {
    type: sum
    group_label: "Token Measures"
    label: "Total Reasoning Tokens"
    sql: ${reasoning_tokens} ;;
    value_format_name: decimal_0
  }

  measure: total_tokens_sum {
    type: sum
    group_label: "Token Measures"
    label: "Total Tokens (In + Out + Reasoning)"
    sql: ${total_tokens} ;;
    value_format_name: decimal_0
  }
}
