include: "/views/raw/fct_ge_bq_slot_cost_attribution.view.lkml"

# =============================================================================
# Refined View: +fct_ge_bq_slot_cost_attribution
# Powers Dashboard GE 03 (BigQuery Agent FinOps & RLS-Safe Slot Triage).
# =============================================================================

view: +fct_ge_bq_slot_cost_attribution {
  # --- 1. Keys ---
  dimension: job_id {
    group_label: "01 Job Identity"
    label: "BigQuery Job ID"
  }

  # --- 2. Dimensions ---
  dimension: project_id {
    group_label: "01 Job Identity"
    label: "BigQuery Data Host Project"
  }

  dimension: user_email {
    group_label: "01 Job Identity"
    label: "Executing User Email"
  }

  dimension: user_domain {
    group_label: "01 Job Identity"
    label: "Executing User Domain"
  }

  dimension: integration_tier {
    group_label: "02 Verified Job Labels"
    label: "BQ Integration Tier (Job Label)"
    description: "BQ_DATA_AGENT (ca-bq-job), BQ_FEDERATED_QUERY_GE (goog-mcp-client), BQ_MCP_SERVER (goog-mcp-server), or BQ_MCP_TOOLBOX (mcp-toolbox-tool)."
  }

  dimension: data_agent_id {
    group_label: "02 Verified Job Labels"
    label: "Data Agent ID (data-agent-id)"
  }

  dimension: conversation_id {
    group_label: "02 Verified Job Labels"
    label: "Conversation ID (conversation-id)"
  }

  dimension: primary_dataset_id {
    group_label: "03 Target Schema"
    label: "Primary BigQuery Dataset"
  }

  dimension: primary_table_id {
    group_label: "03 Target Schema"
    label: "Primary BigQuery Table"
  }

  dimension: bq_job_outcome {
    group_label: "04 Governance Outcome"
    label: "Job Outcome"
  }

  dimension: bq_job_outcome_badge {
    type: string
    group_label: "04 Governance Outcome"
    label: "Job Outcome (Badge)"
    sql: CASE ${bq_job_outcome}
      WHEN 'BLOCKED_POLICY_OR_ACCESS' THEN 'BLOCKED: POLICY'
      WHEN 'BLOCKED_MAX_BYTES_GUARDRAIL' THEN 'BLOCKED: MAX BYTES'
      WHEN 'FAILED_EXECUTION' THEN 'FAILED'
      WHEN 'SUCCESS_WITH_RLS_FILTER' THEN 'RLS ENFORCED'
      ELSE 'SUCCESS'
    END ;;
    html: {% if value == 'BLOCKED: POLICY' or value == 'FAILED' %}
      <span style="background-color:#dc2626;color:#ffffff;padding:2px 8px;border-radius:4px;font-weight:600;font-size:11px;">{{ value }}</span>
    {% elsif value == 'BLOCKED: MAX BYTES' %}
      <span style="background-color:#d97706;color:#ffffff;padding:2px 8px;border-radius:4px;font-weight:600;font-size:11px;">{{ value }}</span>
    {% elsif value == 'RLS ENFORCED' %}
      <span style="background-color:#0284c7;color:#ffffff;padding:2px 8px;border-radius:4px;font-weight:600;font-size:11px;">{{ value }}</span>
    {% else %}
      <span style="background-color:#16a34a;color:#ffffff;padding:2px 8px;border-radius:4px;font-weight:600;font-size:11px;">{{ value }}</span>
    {% endif %} ;;
  }

  dimension: slot_hours { hidden: yes }
  dimension: total_slot_ms { hidden: yes }
  dimension: allocated_slot_usd { hidden: yes }
  dimension: allocated_token_sku_usd { hidden: yes }
  dimension: total_bytes_billed { hidden: yes }
  dimension: total_gigabytes_billed { hidden: yes }
  dimension: execution_duration_ms { hidden: yes }

  # --- 3. Measures ---
  measure: labeled_jobs_count {
    type: count
    group_label: "Job Volume Measures"
    label: "Labeled BQ Agent Jobs"
    value_format_name: decimal_0
    drill_fields: []
    link: {
      label: "Daily Labeled Jobs by Tier (Column)"
      url: "@{VIZ_COLUMN_CHART}{{ link }}&fields=fct_ge_bq_slot_cost_attribution.usage_date,fct_ge_bq_slot_cost_attribution.integration_tier,fct_ge_bq_slot_cost_attribution.labeled_jobs_count&pivots=fct_ge_bq_slot_cost_attribution.integration_tier&sorts=fct_ge_bq_slot_cost_attribution.usage_date+asc&limit=90&vis_config={{ vis_config | encode_uri }}&toggle=dat,pik,vis"
    }
    link: {
      label: "Inspect Labeled BigQuery Jobs (Grid)"
      url: "@{VIZ_GRID_TABLE}{{ link }}&fields=fct_ge_bq_slot_cost_attribution.job_id,fct_ge_bq_slot_cost_attribution.job_ts_time,fct_ge_bq_slot_cost_attribution.user_email,fct_ge_bq_slot_cost_attribution.integration_tier,fct_ge_bq_slot_cost_attribution.primary_dataset_id,fct_ge_bq_slot_cost_attribution.is_rls_redacted,fct_ge_bq_slot_cost_attribution.total_slot_hours_sum,fct_ge_bq_slot_cost_attribution.total_allocated_slot_usd_sum&sorts=fct_ge_bq_slot_cost_attribution.total_slot_hours_sum+desc&limit=50&vis_config={{ vis_config | encode_uri }}&toggle=dat,pik,vis"
    }
  }

  measure: total_slot_hours_sum {
    type: sum
    group_label: "FinOps & Compute Measures"
    label: "Total BigQuery Slot-Hours (RLS-Safe)"
    sql: ${slot_hours} ;;
    value_format_name: decimal_1
  }

  measure: total_slot_seconds_sum {
    type: sum
    group_label: "FinOps & Compute Measures"
    label: "Total Slot-Seconds"
    sql: ${total_slot_ms} / 1000.0 ;;
    value_format_name: decimal_1
  }

  measure: total_allocated_slot_usd_sum {
    type: sum
    group_label: "FinOps & Compute Measures"
    label: "Pro-Rated Cloud Billing Slot Spend (USD)"
    sql: ${allocated_slot_usd} ;;
    value_format_name: usd
    drill_fields: []
    link: {
      label: "Spend by Target Dataset (Column)"
      url: "@{VIZ_COLUMN_CHART}{{ link }}&fields=fct_ge_bq_slot_cost_attribution.primary_dataset_id,fct_ge_bq_slot_cost_attribution.total_allocated_slot_usd_sum&sorts=fct_ge_bq_slot_cost_attribution.total_allocated_slot_usd_sum+desc&limit=15&vis_config={{ vis_config | encode_uri }}&toggle=dat,pik,vis"
    }
  }

  measure: total_allocated_token_sku_usd_sum {
    type: sum
    group_label: "FinOps & Compute Measures"
    label: "Data-Project Conversational Analytics Token Spend (USD)"
    sql: ${allocated_token_sku_usd} ;;
    value_format_name: usd
  }

  measure: total_non_rls_gb_billed_sum {
    type: sum
    group_label: "FinOps & Compute Measures"
    label: "Non-RLS Gigabytes Billed (GB)"
    sql: ${total_gigabytes_billed} ;;
    value_format: "#,##0.00 \"GB\""
  }

  measure: avg_execution_duration_ms {
    type: average
    group_label: "FinOps & Compute Measures"
    label: "Avg Execution Duration (ms)"
    sql: ${execution_duration_ms} ;;
    value_format: "#,##0.0 \"ms\""
  }

  measure: rls_redacted_jobs_count {
    type: count
    group_label: "RLS & Governance Measures"
    label: "RLS-Redacted Jobs (NULL Bytes)"
    filters: [is_rls_redacted: "yes"]
    value_format_name: decimal_0
  }

  measure: rls_redacted_jobs_rate_pct {
    type: number
    group_label: "RLS & Governance Measures"
    label: "RLS-Redacted Job Share %"
    sql: SAFE_DIVIDE(${rls_redacted_jobs_count}, NULLIF(${labeled_jobs_count}, 0)) ;;
    value_format_name: percent_1
  }

  measure: cache_hit_jobs_count {
    type: count
    group_label: "RLS & Governance Measures"
    label: "Cache Hit Jobs"
    filters: [cache_hit: "yes"]
    value_format_name: decimal_0
  }

  measure: cache_hit_rate_pct {
    type: number
    group_label: "RLS & Governance Measures"
    label: "BigQuery Cache Hit Rate %"
    sql: SAFE_DIVIDE(${cache_hit_jobs_count}, NULLIF(${labeled_jobs_count}, 0)) ;;
    value_format_name: percent_1
  }

  measure: failed_or_blocked_jobs_count {
    type: count
    group_label: "RLS & Governance Measures"
    label: "Failed / Blocked Jobs"
    filters: [is_failed_job: "yes"]
    value_format_name: decimal_0
  }

  measure: distinct_job_ids_count {
    hidden: yes
    type: count_distinct
    sql: ${job_id} ;;
  }
}
