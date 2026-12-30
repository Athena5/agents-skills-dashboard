include: "/views/raw/fct_skill_invocations.view.lkml"

# =============================================================================
# Refined View: +fct_skill_invocations
# Skill invocation telemetry and FETCH/SELECTION funnel metrics.
# =============================================================================

view: +fct_skill_invocations {
  # --- 1. Keys ---
  dimension: skill_event_id {
    group_label: "01 Skill Event Identity"
    label: "Skill Event ID"
  }

  dimension: skill_id {
    group_label: "01 Skill Event Identity"
    label: "Skill ID"
  }

  # --- 2. Dimensions ---
  dimension: skill_display_name {
    group_label: "01 Skill Event Identity"
    label: "Skill Display Name"
  }

  dimension: skill_author_email {
    group_label: "02 Ownership & Caller"
    label: "Skill Author Email"
  }

  dimension: invoking_user_email {
    group_label: "02 Ownership & Caller"
    label: "Invoking User Email"
  }

  dimension: invoking_user_domain {
    group_label: "02 Ownership & Caller"
    label: "Invoking User Domain"
  }

  dimension: skill_activity_type {
    group_label: "03 Selection & Telemetry"
    label: "Skill Activity Type (INVOKED / SELECTED / FETCH)"
  }

  dimension: selection_mode {
    group_label: "03 Selection & Telemetry"
    label: "Selection Mode"
  }

  dimension: telemetry_source {
    group_label: "03 Selection & Telemetry"
    label: "Telemetry Source"
  }

  dimension: candidate_skills_offered_count { hidden: yes }

  # --- 3. Measures ---
  measure: skill_invocations_count {
    type: count
    group_label: "Skill Measures"
    label: "Skill Invocations & Selection Events"
    value_format_name: decimal_0
    drill_fields: []
    link: {
      label: "Daily Skill Activity Trend (Line)"
      url: "@{VIZ_LINE_CHART}{{ link }}&fields=fct_skill_invocations.event_date,fct_skill_invocations.skill_invocations_count&sorts=fct_skill_invocations.event_date+asc&limit=90&vis_config={{ vis_config | encode_uri }}&toggle=dat,pik,vis"
    }
    link: {
      label: "Inspect Skill Invocations (Grid)"
      url: "@{VIZ_GRID_TABLE}{{ link }}&fields=fct_skill_invocations.event_ts_time,fct_skill_invocations.skill_id,fct_skill_invocations.skill_display_name,fct_skill_invocations.skill_activity_type,fct_skill_invocations.selection_mode,fct_skill_invocations.invoking_user_email,fct_skill_invocations.telemetry_source&sorts=fct_skill_invocations.event_ts_time+desc&limit=50&vis_config={{ vis_config | encode_uri }}&toggle=dat,pik,vis"
    }
  }

  measure: distinct_skill_users_count {
    type: count_distinct
    group_label: "Skill Measures"
    label: "Distinct Skill Users"
    sql: ${invoking_user_email} ;;
    value_format_name: decimal_0
  }

  measure: distinct_skills_invoked_count {
    type: count_distinct
    group_label: "Skill Measures"
    label: "Distinct Skills Used"
    sql: ${skill_id} ;;
    value_format_name: decimal_0
  }

  measure: avg_candidate_skills_offered {
    type: average
    group_label: "Skill Measures"
    label: "Avg Candidate Skills Offered"
    sql: ${candidate_skills_offered_count} ;;
    value_format_name: decimal_1
  }
}
