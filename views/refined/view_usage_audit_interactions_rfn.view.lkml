include: "/views/raw/view_usage_audit_interactions.view.lkml"

# =============================================================================
# Refined View: +view_usage_audit_interactions
# Powers Dashboard GE 02 (Usage Auditing Interaction Log & Safety NOC).
# =============================================================================

view: +view_usage_audit_interactions {
  # --- 1. Keys ---
  dimension: event_id {
    group_label: "01 Audit Event Identity"
    label: "Audit Event ID (insertId)"
  }

  # --- 2. Dimensions ---
  dimension: engine_id {
    group_label: "01 Audit Event Identity"
    label: "Engine ID"
  }

  dimension: service_label {
    group_label: "01 Audit Event Identity"
    label: "Runtime Source (serviceLabel)"
  }

  dimension: method_name {
    group_label: "01 Audit Event Identity"
    label: "API Method (methodName)"
  }

  dimension: invoking_user_email {
    group_label: "02 Principal & Modality"
    label: "User Principal (userIamPrincipal)"
    description: "Authenticated principal email (NULL when elided)."
  }

  dimension: invoking_user_domain {
    group_label: "02 Principal & Modality"
    label: "User Email Domain"
  }

  dimension: input_modality {
    group_label: "02 Principal & Modality"
    label: "Input Modality (TYPED / VOICE_DICTATED)"
  }

  dimension: model_name {
    group_label: "03 Execution & Connectors"
    label: "Model Used"
  }

  dimension: execution_status {
    group_label: "03 Execution & Connectors"
    label: "Execution Status"
  }

  dimension: connector_type {
    group_label: "03 Execution & Connectors"
    label: "Data Connector Type"
  }

  dimension: user_feedback_rating {
    group_label: "03 Execution & Connectors"
    label: "User Feedback (LIKE / DISLIKE)"
  }

  dimension: safety_audit_badge {
    type: string
    group_label: "04 Safety & Privacy"
    label: "Audit Safety Status (Badge)"
    description: "Bounded HTML badge reflecting jailbreak flags, failed turns, and elision posture."
    sql: CASE
      WHEN ${ignore_jail_breaking_query} THEN 'JAILBREAK FLAGGED'
      WHEN ${execution_status} = 'FAILED' THEN 'RPC / ANSWER FAILED'
      WHEN ${is_sensitive_logging_elided} THEN 'ELIDED (ZDR SAFE)'
      ELSE 'VERIFIED OK'
    END ;;
    html: {% if value == 'JAILBREAK FLAGGED' %}
      <span style="background-color:#dc2626;color:#ffffff;padding:2px 8px;border-radius:4px;font-weight:600;font-size:11px;">{{ value }}</span>
    {% elsif value == 'RPC / ANSWER FAILED' %}
      <span style="background-color:#d97706;color:#ffffff;padding:2px 8px;border-radius:4px;font-weight:600;font-size:11px;">{{ value }}</span>
    {% elsif value == 'ELIDED (ZDR SAFE)' %}
      <span style="background-color:#0284c7;color:#ffffff;padding:2px 8px;border-radius:4px;font-weight:600;font-size:11px;">{{ value }}</span>
    {% else %}
      <span style="background-color:#16a34a;color:#ffffff;padding:2px 8px;border-radius:4px;font-weight:600;font-size:11px;">{{ value }}</span>
    {% endif %} ;;
  }

  dimension: input_tokens { hidden: yes }
  dimension: output_tokens { hidden: yes }
  dimension: reasoning_tokens { hidden: yes }
  dimension: total_tokens { hidden: yes }

  # --- 3. Measures ---
  measure: interactions_count {
    type: count
    group_label: "Volume Measures"
    label: "Total Audited Interactions"
    value_format_name: decimal_0
    drill_fields: []
    link: {
      label: "Daily Interaction Volume (Line)"
      url: "@{VIZ_LINE_CHART}{{ link }}&fields=view_usage_audit_interactions.event_date,view_usage_audit_interactions.interactions_count&sorts=view_usage_audit_interactions.event_date+asc&limit=90&vis_config={{ vis_config | encode_uri }}&toggle=dat,pik,vis"
    }
    link: {
      label: "Inspect Forensic Audit Stream (Grid)"
      url: "@{VIZ_GRID_TABLE}{{ link }}&fields=view_usage_audit_interactions.event_ts_time,view_usage_audit_interactions.invoking_user_email,view_usage_audit_interactions.service_label,view_usage_audit_interactions.method_name,view_usage_audit_interactions.model_name,view_usage_audit_interactions.execution_status,view_usage_audit_interactions.total_tokens_sum&sorts=view_usage_audit_interactions.event_ts_time+desc&limit=50&vis_config={{ vis_config | encode_uri }}&toggle=dat,pik,vis"
    }
  }

  measure: distinct_audited_users_count {
    type: count_distinct
    group_label: "Volume Measures"
    label: "Distinct Audited Users"
    sql: ${invoking_user_email} ;;
    value_format_name: decimal_0
  }

  measure: jailbreak_flags_count {
    type: count
    group_label: "Safety & Privacy Measures"
    label: "Jailbreak Bypass Flags"
    filters: [ignore_jail_breaking_query: "yes"]
    value_format_name: decimal_0
  }

  measure: failed_turns_count {
    type: count
    group_label: "Safety & Privacy Measures"
    label: "Failed Interactions"
    filters: [execution_status: "FAILED"]
    value_format_name: decimal_0
  }

  measure: elided_turns_count {
    type: count
    group_label: "Safety & Privacy Measures"
    label: "Elided Turns (sensitiveLogging=false)"
    filters: [is_sensitive_logging_elided: "yes"]
    value_format_name: decimal_0
  }

  measure: elided_turns_rate_pct {
    type: number
    group_label: "Safety & Privacy Measures"
    label: "Elided Turn Share %"
    sql: SAFE_DIVIDE(${elided_turns_count}, NULLIF(${interactions_count}, 0)) ;;
    value_format_name: percent_1
  }

  measure: safety_or_error_count {
    type: count
    group_label: "Safety & Privacy Measures"
    label: "Safety / Failure Events"
    filters: [has_safety_or_error_flag: "yes"]
    value_format_name: decimal_0
  }

  measure: safety_or_error_rate_pct {
    type: number
    group_label: "Safety & Privacy Measures"
    label: "Safety / Failure Rate %"
    sql: SAFE_DIVIDE(${safety_or_error_count}, NULLIF(${interactions_count}, 0)) ;;
    value_format_name: percent_2
  }

  measure: likes_count {
    type: count
    group_label: "Quality & Feedback Measures"
    label: "Thumbs-Up (LIKE) Count"
    filters: [user_feedback_rating: "LIKE"]
    value_format_name: decimal_0
  }

  measure: dislikes_count {
    type: count
    group_label: "Quality & Feedback Measures"
    label: "Thumbs-Down (DISLIKE) Count"
    filters: [user_feedback_rating: "DISLIKE"]
    value_format_name: decimal_0
  }

  measure: positive_feedback_rate_pct {
    type: number
    group_label: "Quality & Feedback Measures"
    label: "Positive Feedback Rate %"
    sql: SAFE_DIVIDE(${likes_count}, NULLIF(${likes_count} + ${dislikes_count}, 0)) ;;
    value_format_name: percent_1
  }

  measure: avg_grounding_confidence {
    type: average
    group_label: "Quality & Feedback Measures"
    label: "Avg Grounding Confidence"
    sql: ${grounding_confidence_score} ;;
    value_format_name: percent_1
  }

  measure: avg_citation_count {
    type: average
    group_label: "Quality & Feedback Measures"
    label: "Avg Grounded Citations"
    sql: ${citation_count} ;;
    value_format_name: decimal_1
  }

  measure: total_file_activities_sum {
    type: sum
    group_label: "Quality & Feedback Measures"
    label: "Total File Activities"
    sql: ${file_activity_count} ;;
    value_format_name: decimal_0
  }

  measure: total_input_tokens_sum {
    type: sum
    group_label: "Trace Token Measures"
    label: "Total Input Tokens"
    sql: ${input_tokens} ;;
    value_format_name: decimal_0
  }

  measure: total_output_tokens_sum {
    type: sum
    group_label: "Trace Token Measures"
    label: "Total Output Tokens"
    sql: ${output_tokens} ;;
    value_format_name: decimal_0
  }

  measure: total_reasoning_tokens_sum {
    type: sum
    group_label: "Trace Token Measures"
    label: "Total Reasoning Tokens"
    sql: ${reasoning_tokens} ;;
    value_format_name: decimal_0
  }

  measure: total_tokens_sum {
    type: sum
    group_label: "Trace Token Measures"
    label: "Total Trace Tokens"
    sql: ${total_tokens} ;;
    value_format_name: decimal_0
    drill_fields: []
    link: {
      label: "Token Consumption by Model (Column)"
      url: "@{VIZ_COLUMN_CHART}{{ link }}&fields=view_usage_audit_interactions.model_name,view_usage_audit_interactions.total_input_tokens_sum,view_usage_audit_interactions.total_output_tokens_sum&sorts=view_usage_audit_interactions.total_input_tokens_sum+desc&limit=15&vis_config={{ vis_config | encode_uri }}&toggle=dat,pik,vis"
    }
  }

  measure: distinct_event_ids_count {
    hidden: yes
    type: count_distinct
    sql: ${event_id} ;;
  }
}
