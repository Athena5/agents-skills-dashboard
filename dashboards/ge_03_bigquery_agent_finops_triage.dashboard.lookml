- dashboard: ge_03_bigquery_agent_finops_triage
  title: "GE 03 - BigQuery Agent FinOps & RLS-Safe Slot Cost Attribution"
  layout: newspaper
  preferred_viewer: dashboards-next
  crossfilter_enabled: true
  description: "Production RLS-safe BigQuery FinOps dashboard backed by fct_ge_bq_slot_cost_attribution. Classifies BigQuery data host project INFORMATION_SCHEMA.JOBS_BY_PROJECT via four verified labels (ca-bq-job, goog-mcp-client, goog-mcp-server, mcp-toolbox-tool) and pro-rates Cloud Billing Export slot SKUs by total_slot_ms so RLS-redacted NULL-bytes queries retain full cost attribution."

  filters:
    - name: usage_date
      title: "BigQuery Job Date Window"
      type: field_filter
      default_value: "30 day"
      allow_multiple_values: false
      required: false
      ui_config:
        type: relative_timeframes
        display: inline
      model: ge_agent_governance
      explore: ge_bigquery_slot_finops
      field: fct_ge_bq_slot_cost_attribution.usage_date

    - name: integration_tier
      title: "BQ Integration Tier (Job Label)"
      type: field_filter
      default_value: ""
      allow_multiple_values: true
      required: false
      ui_config:
        type: checkboxes
        display: inline
      model: ge_agent_governance
      explore: ge_bigquery_slot_finops
      field: fct_ge_bq_slot_cost_attribution.integration_tier

    - name: project_id
      title: "BigQuery Data Host Project"
      type: field_filter
      default_value: ""
      allow_multiple_values: true
      required: false
      ui_config:
        type: tag_list
        display: popover
      model: ge_agent_governance
      explore: ge_bigquery_slot_finops
      field: fct_ge_bq_slot_cost_attribution.project_id

    - name: primary_dataset_id
      title: "Target BigQuery Dataset"
      type: field_filter
      default_value: ""
      allow_multiple_values: true
      required: false
      ui_config:
        type: tag_list
        display: popover
      model: ge_agent_governance
      explore: ge_bigquery_slot_finops
      field: fct_ge_bq_slot_cost_attribution.primary_dataset_id

    - name: bq_job_outcome
      title: "Job Outcome"
      type: field_filter
      default_value: ""
      allow_multiple_values: true
      required: false
      ui_config:
        type: checkboxes
        display: popover
      model: ge_agent_governance
      explore: ge_bigquery_slot_finops
      field: fct_ge_bq_slot_cost_attribution.bq_job_outcome

    - name: is_rls_redacted
      title: "RLS-Redacted Bytes?"
      type: field_filter
      default_value: ""
      allow_multiple_values: true
      required: false
      ui_config:
        type: button_toggles
        display: popover
      model: ge_agent_governance
      explore: ge_bigquery_slot_finops
      field: fct_ge_bq_slot_cost_attribution.is_rls_redacted

  elements:
    - name: header_ge_03
      type: text
      title_text: ""
      subtitle_text: ""
      body_text: |
        <div style="background:linear-gradient(135deg,#0f172a 0%,#065f46 100%);color:#ffffff;padding:16px 22px;border-radius:10px;border-left:5px solid #10b981;font-family:'Google Sans',Roboto,sans-serif;">
          <div style="display:flex;justify-content:space-between;align-items:center;flex-wrap:wrap;gap:12px;">
            <div>
              <div style="font-size:11px;text-transform:uppercase;letter-spacing:1.2px;color:#6ee7b7;font-weight:700;">Production FinOps &bull; INFORMATION_SCHEMA.JOBS_BY_PROJECT + Cloud Billing Export</div>
              <div style="font-size:20px;font-weight:700;margin-top:3px;">03 &mdash; BigQuery Agent FinOps &amp; RLS-Safe Slot Cost Attribution</div>
              <div style="font-size:12px;color:#cbd5e1;margin-top:3px;">Classifies verified job labels (<code>ca-bq-job</code>, <code>goog-mcp-client</code>, <code>goog-mcp-server</code>, <code>mcp-toolbox-tool</code>) and pro-rates Cloud Billing slot SKUs by <code>total_slot_ms</code>.</div>
            </div>
            <div style="display:flex;gap:8px;flex-wrap:wrap;">
              <a href="/dashboards/ge_agent_governance::ge_01_user_level_metrics_hub" style="background:#334155;color:#ffffff;padding:7px 13px;border-radius:6px;text-decoration:none;font-size:12px;font-weight:600;">01 User-Level Metrics</a>
              <a href="/dashboards/ge_agent_governance::ge_02_usage_auditing_interaction_noc" style="background:#334155;color:#ffffff;padding:7px 13px;border-radius:6px;text-decoration:none;font-size:12px;font-weight:600;">02 Usage Audit Logs NOC</a>
              <a href="/dashboards/ge_agent_governance::ge_03_bigquery_agent_finops_triage" style="background:#059669;color:#ffffff;padding:7px 13px;border-radius:6px;text-decoration:none;font-size:12px;font-weight:700;">03 BigQuery Agent FinOps</a>
              <a href="/dashboards/ge_agent_governance::ge_04_low_code_agent_and_skills_governance" style="background:#334155;color:#ffffff;padding:7px 13px;border-radius:6px;text-decoration:none;font-size:12px;font-weight:600;">04 Agent &amp; Skills Governance</a>
            </div>
          </div>
        </div>
      row: 0
      col: 0
      width: 24
      height: 3

    # --- ROW 3: 4 KPI Scorecards (width 6 each) ---
    - name: kpi_labeled_bq_jobs
      title: "Labeled BigQuery Agent Jobs"
      model: ge_agent_governance
      explore: ge_bigquery_slot_finops
      type: single_value
      fields:
        - fct_ge_bq_slot_cost_attribution.labeled_jobs_count
        - fct_ge_bq_slot_cost_attribution.failed_or_blocked_jobs_count
      show_single_value_title: true
      show_comparison: true
      comparison_type: value
      comparison_label: "Failed / Blocked Jobs"
      single_value_title: "LABELED BQ AGENT JOBS"
      listen:
        usage_date: fct_ge_bq_slot_cost_attribution.usage_date
        integration_tier: fct_ge_bq_slot_cost_attribution.integration_tier
        project_id: fct_ge_bq_slot_cost_attribution.project_id
        primary_dataset_id: fct_ge_bq_slot_cost_attribution.primary_dataset_id
        bq_job_outcome: fct_ge_bq_slot_cost_attribution.bq_job_outcome
        is_rls_redacted: fct_ge_bq_slot_cost_attribution.is_rls_redacted
      row: 3
      col: 0
      width: 6
      height: 4

    - name: kpi_total_slot_hours
      title: "Total BigQuery Slot-Hours (RLS-Safe)"
      model: ge_agent_governance
      explore: ge_bigquery_slot_finops
      type: single_value
      fields:
        - fct_ge_bq_slot_cost_attribution.total_slot_hours_sum
        - fct_ge_bq_slot_cost_attribution.cache_hit_rate_pct
      show_single_value_title: true
      show_comparison: true
      comparison_type: value
      comparison_label: "Cache Hit Rate %"
      single_value_title: "TOTAL SLOT-HOURS (RLS-SAFE)"
      listen:
        usage_date: fct_ge_bq_slot_cost_attribution.usage_date
        integration_tier: fct_ge_bq_slot_cost_attribution.integration_tier
        project_id: fct_ge_bq_slot_cost_attribution.project_id
        primary_dataset_id: fct_ge_bq_slot_cost_attribution.primary_dataset_id
        bq_job_outcome: fct_ge_bq_slot_cost_attribution.bq_job_outcome
        is_rls_redacted: fct_ge_bq_slot_cost_attribution.is_rls_redacted
      row: 3
      col: 6
      width: 6
      height: 4

    - name: kpi_allocated_slot_spend
      title: "Pro-Rated Cloud Billing Slot Spend (USD)"
      model: ge_agent_governance
      explore: ge_bigquery_slot_finops
      type: single_value
      fields:
        - fct_ge_bq_slot_cost_attribution.total_allocated_slot_usd_sum
        - fct_ge_bq_slot_cost_attribution.total_allocated_token_sku_usd_sum
      show_single_value_title: true
      show_comparison: true
      comparison_type: value
      comparison_label: "Data-Project Token SKU Spend"
      single_value_title: "PRO-RATED BQ SLOT SPEND (USD)"
      listen:
        usage_date: fct_ge_bq_slot_cost_attribution.usage_date
        integration_tier: fct_ge_bq_slot_cost_attribution.integration_tier
        project_id: fct_ge_bq_slot_cost_attribution.project_id
        primary_dataset_id: fct_ge_bq_slot_cost_attribution.primary_dataset_id
        bq_job_outcome: fct_ge_bq_slot_cost_attribution.bq_job_outcome
        is_rls_redacted: fct_ge_bq_slot_cost_attribution.is_rls_redacted
      row: 3
      col: 12
      width: 6
      height: 4

    - name: kpi_rls_redacted_share
      title: "RLS-Redacted Job Share % (NULL Bytes)"
      model: ge_agent_governance
      explore: ge_bigquery_slot_finops
      type: single_value
      fields:
        - fct_ge_bq_slot_cost_attribution.rls_redacted_jobs_rate_pct
        - fct_ge_bq_slot_cost_attribution.rls_redacted_jobs_count
      show_single_value_title: true
      show_comparison: true
      comparison_type: value
      comparison_label: "RLS-Redacted Jobs Slot-Costed"
      single_value_title: "RLS-REDACTED SHARE % (SLOT-COSTED)"
      listen:
        usage_date: fct_ge_bq_slot_cost_attribution.usage_date
        integration_tier: fct_ge_bq_slot_cost_attribution.integration_tier
        project_id: fct_ge_bq_slot_cost_attribution.project_id
        primary_dataset_id: fct_ge_bq_slot_cost_attribution.primary_dataset_id
        bq_job_outcome: fct_ge_bq_slot_cost_attribution.bq_job_outcome
        is_rls_redacted: fct_ge_bq_slot_cost_attribution.is_rls_redacted
      row: 3
      col: 18
      width: 6
      height: 4

    # --- ROW 7: Daily Slot-Hours & Dataset FinOps ---
    - name: chart_daily_slot_hours_by_tier
      title: "Daily BigQuery Slot-Hours by Verified Job Label Tier"
      model: ge_agent_governance
      explore: ge_bigquery_slot_finops
      type: looker_area
      fields:
        - fct_ge_bq_slot_cost_attribution.usage_date
        - fct_ge_bq_slot_cost_attribution.integration_tier
        - fct_ge_bq_slot_cost_attribution.total_slot_hours_sum
      pivots:
        - fct_ge_bq_slot_cost_attribution.integration_tier
      sorts:
        - fct_ge_bq_slot_cost_attribution.usage_date asc
      limit: 500
      stacking: normal
      show_view_names: false
      legend_position: center
      listen:
        usage_date: fct_ge_bq_slot_cost_attribution.usage_date
        integration_tier: fct_ge_bq_slot_cost_attribution.integration_tier
        project_id: fct_ge_bq_slot_cost_attribution.project_id
        primary_dataset_id: fct_ge_bq_slot_cost_attribution.primary_dataset_id
        bq_job_outcome: fct_ge_bq_slot_cost_attribution.bq_job_outcome
        is_rls_redacted: fct_ge_bq_slot_cost_attribution.is_rls_redacted
      row: 7
      col: 0
      width: 12
      height: 8

    - name: chart_dataset_finops_and_cache
      title: "Target BigQuery Dataset FinOps: Slot Spend (USD) & Cache Hit Rate %"
      model: ge_agent_governance
      explore: ge_bigquery_slot_finops
      type: looker_column
      fields:
        - fct_ge_bq_slot_cost_attribution.primary_dataset_id
        - fct_ge_bq_slot_cost_attribution.total_allocated_slot_usd_sum
        - fct_ge_bq_slot_cost_attribution.cache_hit_rate_pct
      filters:
        fct_ge_bq_slot_cost_attribution.primary_dataset_id: "-NULL"
      sorts:
        - fct_ge_bq_slot_cost_attribution.total_allocated_slot_usd_sum desc
      limit: 15
      show_view_names: false
      show_value_labels: true
      series_types:
        fct_ge_bq_slot_cost_attribution.cache_hit_rate_pct: line
      y_axes:
        - label: "Allocated Slot Spend (USD)"
          orientation: left
          series:
            - id: fct_ge_bq_slot_cost_attribution.total_allocated_slot_usd_sum
              name: "Allocated Slot Spend (USD)"
          showLabels: true
          showValues: true
        - label: "Cache Hit Rate %"
          orientation: right
          series:
            - id: fct_ge_bq_slot_cost_attribution.cache_hit_rate_pct
              name: "Cache Hit Rate %"
          showLabels: true
          showValues: true
      listen:
        usage_date: fct_ge_bq_slot_cost_attribution.usage_date
        integration_tier: fct_ge_bq_slot_cost_attribution.integration_tier
        project_id: fct_ge_bq_slot_cost_attribution.project_id
        primary_dataset_id: fct_ge_bq_slot_cost_attribution.primary_dataset_id
        bq_job_outcome: fct_ge_bq_slot_cost_attribution.bq_job_outcome
        is_rls_redacted: fct_ge_bq_slot_cost_attribution.is_rls_redacted
      row: 7
      col: 12
      width: 12
      height: 8

    # --- ROW 15: Outcome Breakdown & Data Agent Compute Profile ---
    - name: chart_job_outcomes_by_tier
      title: "BigQuery Job Governance Outcomes by Verified Label Tier"
      model: ge_agent_governance
      explore: ge_bigquery_slot_finops
      type: looker_bar
      fields:
        - fct_ge_bq_slot_cost_attribution.integration_tier
        - fct_ge_bq_slot_cost_attribution.bq_job_outcome
        - fct_ge_bq_slot_cost_attribution.labeled_jobs_count
      pivots:
        - fct_ge_bq_slot_cost_attribution.bq_job_outcome
      sorts:
        - fct_ge_bq_slot_cost_attribution.integration_tier asc
      limit: 20
      stacking: normal
      show_view_names: false
      show_value_labels: true
      listen:
        usage_date: fct_ge_bq_slot_cost_attribution.usage_date
        integration_tier: fct_ge_bq_slot_cost_attribution.integration_tier
        project_id: fct_ge_bq_slot_cost_attribution.project_id
        primary_dataset_id: fct_ge_bq_slot_cost_attribution.primary_dataset_id
        bq_job_outcome: fct_ge_bq_slot_cost_attribution.bq_job_outcome
        is_rls_redacted: fct_ge_bq_slot_cost_attribution.is_rls_redacted
      row: 15
      col: 0
      width: 12
      height: 8

    - name: chart_data_agent_compute_profile
      title: "Data Agent Compute Profile: Slot-Seconds & Avg Execution Duration (ms)"
      model: ge_agent_governance
      explore: ge_bigquery_slot_finops
      type: looker_column
      fields:
        - fct_ge_bq_slot_cost_attribution.data_agent_id
        - fct_ge_bq_slot_cost_attribution.total_slot_seconds_sum
        - fct_ge_bq_slot_cost_attribution.avg_execution_duration_ms
      filters:
        fct_ge_bq_slot_cost_attribution.data_agent_id: "-NULL"
      sorts:
        - fct_ge_bq_slot_cost_attribution.total_slot_seconds_sum desc
      limit: 15
      show_view_names: false
      show_value_labels: true
      series_types:
        fct_ge_bq_slot_cost_attribution.avg_execution_duration_ms: line
      y_axes:
        - label: "Total Slot-Seconds"
          orientation: left
          series:
            - id: fct_ge_bq_slot_cost_attribution.total_slot_seconds_sum
              name: "Total Slot-Seconds"
          showLabels: true
          showValues: true
        - label: "Avg Execution Duration (ms)"
          orientation: right
          series:
            - id: fct_ge_bq_slot_cost_attribution.avg_execution_duration_ms
              name: "Avg Duration (ms)"
          showLabels: true
          showValues: true
      listen:
        usage_date: fct_ge_bq_slot_cost_attribution.usage_date
        integration_tier: fct_ge_bq_slot_cost_attribution.integration_tier
        project_id: fct_ge_bq_slot_cost_attribution.project_id
        primary_dataset_id: fct_ge_bq_slot_cost_attribution.primary_dataset_id
        bq_job_outcome: fct_ge_bq_slot_cost_attribution.bq_job_outcome
        is_rls_redacted: fct_ge_bq_slot_cost_attribution.is_rls_redacted
      row: 15
      col: 12
      width: 12
      height: 8

    # --- ROW 23: Labeled Jobs Ledger & Principal FinOps Outliers ---
    - name: tbl_labeled_bq_jobs_ledger
      title: "Labeled BigQuery Agent Jobs: Tier, Data Agent ID, RLS Status & Allocated Spend"
      model: ge_agent_governance
      explore: ge_bigquery_slot_finops
      type: looker_grid
      fields:
        - fct_ge_bq_slot_cost_attribution.job_id
        - fct_ge_bq_slot_cost_attribution.job_ts_time
        - fct_ge_bq_slot_cost_attribution.user_email
        - fct_ge_bq_slot_cost_attribution.integration_tier
        - fct_ge_bq_slot_cost_attribution.data_agent_id
        - fct_ge_bq_slot_cost_attribution.primary_dataset_id
        - fct_ge_bq_slot_cost_attribution.primary_table_id
        - fct_ge_bq_slot_cost_attribution.is_rls_redacted
        - fct_ge_bq_slot_cost_attribution.bq_job_outcome_badge
        - fct_ge_bq_slot_cost_attribution.total_slot_hours_sum
        - fct_ge_bq_slot_cost_attribution.total_allocated_slot_usd_sum
      sorts:
        - fct_ge_bq_slot_cost_attribution.total_slot_hours_sum desc
      limit: 50
      show_view_names: false
      show_row_numbers: true
      size_to_fit: true
      table_theme: white
      listen:
        usage_date: fct_ge_bq_slot_cost_attribution.usage_date
        integration_tier: fct_ge_bq_slot_cost_attribution.integration_tier
        project_id: fct_ge_bq_slot_cost_attribution.project_id
        primary_dataset_id: fct_ge_bq_slot_cost_attribution.primary_dataset_id
        bq_job_outcome: fct_ge_bq_slot_cost_attribution.bq_job_outcome
        is_rls_redacted: fct_ge_bq_slot_cost_attribution.is_rls_redacted
      row: 23
      col: 0
      width: 14
      height: 10

    - name: tbl_bq_finops_principal_outliers
      title: "FinOps Outliers by Principal (Slot-Hours, Allocated Spend & Failures)"
      model: ge_agent_governance
      explore: ge_bigquery_slot_finops
      type: looker_grid
      fields:
        - fct_ge_bq_slot_cost_attribution.user_email
        - fct_ge_bq_slot_cost_attribution.user_domain
        - fct_ge_bq_slot_cost_attribution.labeled_jobs_count
        - fct_ge_bq_slot_cost_attribution.total_slot_hours_sum
        - fct_ge_bq_slot_cost_attribution.total_allocated_slot_usd_sum
        - fct_ge_bq_slot_cost_attribution.rls_redacted_jobs_rate_pct
        - fct_ge_bq_slot_cost_attribution.failed_or_blocked_jobs_count
        - fct_ge_bq_slot_cost_attribution.cache_hit_rate_pct
      filters:
        fct_ge_bq_slot_cost_attribution.user_email: "-NULL"
      sorts:
        - fct_ge_bq_slot_cost_attribution.total_slot_hours_sum desc
      limit: 40
      show_view_names: false
      show_row_numbers: true
      size_to_fit: true
      table_theme: white
      listen:
        usage_date: fct_ge_bq_slot_cost_attribution.usage_date
        integration_tier: fct_ge_bq_slot_cost_attribution.integration_tier
        project_id: fct_ge_bq_slot_cost_attribution.project_id
        primary_dataset_id: fct_ge_bq_slot_cost_attribution.primary_dataset_id
        bq_job_outcome: fct_ge_bq_slot_cost_attribution.bq_job_outcome
        is_rls_redacted: fct_ge_bq_slot_cost_attribution.is_rls_redacted
      row: 23
      col: 14
      width: 10
      height: 10
