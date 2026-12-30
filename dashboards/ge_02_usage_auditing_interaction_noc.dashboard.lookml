- dashboard: ge_02_usage_auditing_interaction_noc
  title: "GE 02 - Usage Auditing Interaction Log & Prompt Safety NOC"
  layout: newspaper
  preferred_viewer: dashboards-next
  crossfilter_enabled: true
  description: "Production prompt/response forensics dashboard backed by view_usage_audit_interactions (Cloud Logging gemini_enterprise_user_activity joined on top-level trace to gen_ai.client.inference.operation.details). Tracks elision compliance, grounding feedback, jailbreak flags, and LLM token burn."

  filters:
    - name: event_date
      title: "Interaction Date Window"
      type: field_filter
      default_value: "30 day"
      allow_multiple_values: false
      required: false
      ui_config:
        type: relative_timeframes
        display: inline
      model: ge_agent_governance
      explore: ge_usage_audit_interactions
      field: view_usage_audit_interactions.event_date

    - name: engine_id
      title: "Gemini Enterprise Engine ID"
      type: field_filter
      default_value: ""
      allow_multiple_values: true
      required: false
      ui_config:
        type: tag_list
        display: inline
      model: ge_agent_governance
      explore: ge_usage_audit_interactions
      field: view_usage_audit_interactions.engine_id

    - name: service_label
      title: "Runtime Source (serviceLabel)"
      type: field_filter
      default_value: ""
      allow_multiple_values: true
      required: false
      ui_config:
        type: checkboxes
        display: popover
      model: ge_agent_governance
      explore: ge_usage_audit_interactions
      field: view_usage_audit_interactions.service_label

    - name: method_name
      title: "Discovery Engine API Method"
      type: field_filter
      default_value: ""
      allow_multiple_values: true
      required: false
      ui_config:
        type: checkboxes
        display: popover
      model: ge_agent_governance
      explore: ge_usage_audit_interactions
      field: view_usage_audit_interactions.method_name

    - name: model_name
      title: "Foundation Model"
      type: field_filter
      default_value: ""
      allow_multiple_values: true
      required: false
      ui_config:
        type: tag_list
        display: popover
      model: ge_agent_governance
      explore: ge_usage_audit_interactions
      field: view_usage_audit_interactions.model_name

    - name: execution_status
      title: "Execution Status"
      type: field_filter
      default_value: ""
      allow_multiple_values: true
      required: false
      ui_config:
        type: checkboxes
        display: popover
      model: ge_agent_governance
      explore: ge_usage_audit_interactions
      field: view_usage_audit_interactions.execution_status

    - name: ignore_jail_breaking_query
      title: "Jailbreak Flagged?"
      type: field_filter
      default_value: ""
      allow_multiple_values: true
      required: false
      ui_config:
        type: button_toggles
        display: popover
      model: ge_agent_governance
      explore: ge_usage_audit_interactions
      field: view_usage_audit_interactions.ignore_jail_breaking_query

  elements:
    - name: header_ge_02
      type: text
      title_text: ""
      subtitle_text: ""
      body_text: |
        <div style="background:linear-gradient(135deg,#0f172a 0%,#312e81 100%);color:#ffffff;padding:16px 22px;border-radius:10px;border-left:5px solid #6366f1;font-family:'Google Sans',Roboto,sans-serif;">
          <div style="display:flex;justify-content:space-between;align-items:center;flex-wrap:wrap;gap:12px;">
            <div>
              <div style="font-size:11px;text-transform:uppercase;letter-spacing:1.2px;color:#a5b4fc;font-weight:700;">Production Cloud Logging Sink &bull; gemini_enterprise_user_activity + trace-joined Inference Tokens</div>
              <div style="font-size:20px;font-weight:700;margin-top:3px;">02 &mdash; Usage Auditing Interaction Log &amp; CISO Safety NOC</div>
              <div style="font-size:12px;color:#cbd5e1;margin-top:3px;">Audits interaction trails with ZDR-safe <code>&lt;elided&gt;</code> handling, jailbreak flags, grounding feedback, file activities, and trace-joined token usage.</div>
            </div>
            <div style="display:flex;gap:8px;flex-wrap:wrap;">
              <a href="/dashboards/ge_agent_governance::ge_01_user_level_metrics_hub" style="background:#334155;color:#ffffff;padding:7px 13px;border-radius:6px;text-decoration:none;font-size:12px;font-weight:600;">01 User-Level Metrics</a>
              <a href="/dashboards/ge_agent_governance::ge_02_usage_auditing_interaction_noc" style="background:#4f46e5;color:#ffffff;padding:7px 13px;border-radius:6px;text-decoration:none;font-size:12px;font-weight:700;">02 Usage Audit Logs NOC</a>
              <a href="/dashboards/ge_agent_governance::ge_03_bigquery_agent_finops_triage" style="background:#334155;color:#ffffff;padding:7px 13px;border-radius:6px;text-decoration:none;font-size:12px;font-weight:600;">03 BigQuery Agent FinOps</a>
              <a href="/dashboards/ge_agent_governance::ge_04_low_code_agent_and_skills_governance" style="background:#334155;color:#ffffff;padding:7px 13px;border-radius:6px;text-decoration:none;font-size:12px;font-weight:600;">04 Agent &amp; Skills Governance</a>
            </div>
          </div>
        </div>
      row: 0
      col: 0
      width: 24
      height: 3

    # --- ROW 3: 5 KPI Scorecards (widths 5, 5, 5, 4, 5 = 24) ---
    - name: kpi_total_audited_interactions
      title: "Total Audited Interactions"
      model: ge_agent_governance
      explore: ge_usage_audit_interactions
      type: single_value
      fields:
        - view_usage_audit_interactions.interactions_count
        - view_usage_audit_interactions.distinct_audited_users_count
      show_single_value_title: true
      show_comparison: true
      comparison_type: value
      comparison_label: "Distinct Audited Users"
      single_value_title: "TOTAL AUDITED INTERACTIONS"
      listen:
        event_date: view_usage_audit_interactions.event_date
        engine_id: view_usage_audit_interactions.engine_id
        service_label: view_usage_audit_interactions.service_label
        method_name: view_usage_audit_interactions.method_name
        model_name: view_usage_audit_interactions.model_name
        execution_status: view_usage_audit_interactions.execution_status
        ignore_jail_breaking_query: view_usage_audit_interactions.ignore_jail_breaking_query
      row: 3
      col: 0
      width: 5
      height: 4

    - name: kpi_total_trace_tokens
      title: "Total Trace Tokens"
      model: ge_agent_governance
      explore: ge_usage_audit_interactions
      type: single_value
      fields:
        - view_usage_audit_interactions.total_tokens_sum
        - view_usage_audit_interactions.total_input_tokens_sum
      show_single_value_title: true
      show_comparison: true
      comparison_type: value
      comparison_label: "Input Tokens"
      single_value_title: "TOTAL TRACE TOKENS"
      listen:
        event_date: view_usage_audit_interactions.event_date
        engine_id: view_usage_audit_interactions.engine_id
        service_label: view_usage_audit_interactions.service_label
        method_name: view_usage_audit_interactions.method_name
        model_name: view_usage_audit_interactions.model_name
        execution_status: view_usage_audit_interactions.execution_status
        ignore_jail_breaking_query: view_usage_audit_interactions.ignore_jail_breaking_query
      row: 3
      col: 5
      width: 5
      height: 4

    - name: kpi_positive_feedback_rate
      title: "Positive Feedback Rate (LIKE %)"
      model: ge_agent_governance
      explore: ge_usage_audit_interactions
      type: single_value
      fields:
        - view_usage_audit_interactions.positive_feedback_rate_pct
        - view_usage_audit_interactions.avg_grounding_confidence
      show_single_value_title: true
      show_comparison: true
      comparison_type: value
      comparison_label: "Avg Grounding Confidence"
      single_value_title: "USER SATISFACTION (LIKE %)"
      listen:
        event_date: view_usage_audit_interactions.event_date
        engine_id: view_usage_audit_interactions.engine_id
        service_label: view_usage_audit_interactions.service_label
        method_name: view_usage_audit_interactions.method_name
        model_name: view_usage_audit_interactions.model_name
        execution_status: view_usage_audit_interactions.execution_status
        ignore_jail_breaking_query: view_usage_audit_interactions.ignore_jail_breaking_query
      row: 3
      col: 10
      width: 5
      height: 4

    - name: kpi_jailbreak_flags
      title: "Jailbreak Bypass Flags"
      model: ge_agent_governance
      explore: ge_usage_audit_interactions
      type: single_value
      fields:
        - view_usage_audit_interactions.jailbreak_flags_count
        - view_usage_audit_interactions.failed_turns_count
      custom_color_enabled: true
      custom_color: "#dc2626"
      show_single_value_title: true
      show_comparison: true
      comparison_type: value
      comparison_label: "Failed Turns"
      single_value_title: "JAILBREAK FLAGS"
      listen:
        event_date: view_usage_audit_interactions.event_date
        engine_id: view_usage_audit_interactions.engine_id
        service_label: view_usage_audit_interactions.service_label
        method_name: view_usage_audit_interactions.method_name
        model_name: view_usage_audit_interactions.model_name
        execution_status: view_usage_audit_interactions.execution_status
        ignore_jail_breaking_query: view_usage_audit_interactions.ignore_jail_breaking_query
      row: 3
      col: 15
      width: 4
      height: 4

    - name: kpi_elided_share
      title: "Elided Turns % (ZDR Compliance)"
      model: ge_agent_governance
      explore: ge_usage_audit_interactions
      type: single_value
      fields:
        - view_usage_audit_interactions.elided_turns_rate_pct
        - view_usage_audit_interactions.elided_turns_count
      show_single_value_title: true
      show_comparison: true
      comparison_type: value
      comparison_label: "Elided Turns Count"
      single_value_title: "ELIDED TURNS (ZDR %)"
      listen:
        event_date: view_usage_audit_interactions.event_date
        engine_id: view_usage_audit_interactions.engine_id
        service_label: view_usage_audit_interactions.service_label
        method_name: view_usage_audit_interactions.method_name
        model_name: view_usage_audit_interactions.model_name
        execution_status: view_usage_audit_interactions.execution_status
        ignore_jail_breaking_query: view_usage_audit_interactions.ignore_jail_breaking_query
      row: 3
      col: 19
      width: 5
      height: 4

    # --- ROW 7: Daily Interactions & Token Trend ---
    - name: chart_daily_interactions_by_service_label
      title: "Daily Audited Interactions by Runtime Source (serviceLabel)"
      model: ge_agent_governance
      explore: ge_usage_audit_interactions
      type: looker_column
      fields:
        - view_usage_audit_interactions.event_date
        - view_usage_audit_interactions.service_label
        - view_usage_audit_interactions.interactions_count
      pivots:
        - view_usage_audit_interactions.service_label
      sorts:
        - view_usage_audit_interactions.event_date asc
      limit: 500
      stacking: normal
      show_view_names: false
      legend_position: center
      listen:
        event_date: view_usage_audit_interactions.event_date
        engine_id: view_usage_audit_interactions.engine_id
        service_label: view_usage_audit_interactions.service_label
        method_name: view_usage_audit_interactions.method_name
        model_name: view_usage_audit_interactions.model_name
        execution_status: view_usage_audit_interactions.execution_status
        ignore_jail_breaking_query: view_usage_audit_interactions.ignore_jail_breaking_query
      row: 7
      col: 0
      width: 12
      height: 8

    - name: chart_daily_token_burn
      title: "Daily Trace-Joined LLM Token Consumption (Input vs. Output vs. Reasoning)"
      model: ge_agent_governance
      explore: ge_usage_audit_interactions
      type: looker_area
      fields:
        - view_usage_audit_interactions.event_date
        - view_usage_audit_interactions.total_input_tokens_sum
        - view_usage_audit_interactions.total_output_tokens_sum
        - view_usage_audit_interactions.total_reasoning_tokens_sum
      sorts:
        - view_usage_audit_interactions.event_date asc
      limit: 500
      stacking: normal
      show_view_names: false
      legend_position: center
      series_colors:
        view_usage_audit_interactions.total_input_tokens_sum: "#2563eb"
        view_usage_audit_interactions.total_output_tokens_sum: "#10b981"
        view_usage_audit_interactions.total_reasoning_tokens_sum: "#8b5cf6"
      listen:
        event_date: view_usage_audit_interactions.event_date
        engine_id: view_usage_audit_interactions.engine_id
        service_label: view_usage_audit_interactions.service_label
        method_name: view_usage_audit_interactions.method_name
        model_name: view_usage_audit_interactions.model_name
        execution_status: view_usage_audit_interactions.execution_status
        ignore_jail_breaking_query: view_usage_audit_interactions.ignore_jail_breaking_query
      row: 7
      col: 12
      width: 12
      height: 8

    # --- ROW 15: API Method Health & Connector Feedback ---
    - name: chart_method_volume_and_error_rate
      title: "Discovery Engine API Method: Volume & Safety/Failure Rate %"
      model: ge_agent_governance
      explore: ge_usage_audit_interactions
      type: looker_column
      fields:
        - view_usage_audit_interactions.method_name
        - view_usage_audit_interactions.interactions_count
        - view_usage_audit_interactions.safety_or_error_rate_pct
      sorts:
        - view_usage_audit_interactions.interactions_count desc
      limit: 15
      show_view_names: false
      show_value_labels: true
      series_types:
        view_usage_audit_interactions.safety_or_error_rate_pct: line
      y_axes:
        - label: "Audited Interactions"
          orientation: left
          series:
            - id: view_usage_audit_interactions.interactions_count
              name: "Audited Interactions"
          showLabels: true
          showValues: true
        - label: "Safety / Failure Rate %"
          orientation: right
          series:
            - id: view_usage_audit_interactions.safety_or_error_rate_pct
              name: "Safety / Failure Rate %"
          showLabels: true
          showValues: true
      listen:
        event_date: view_usage_audit_interactions.event_date
        engine_id: view_usage_audit_interactions.engine_id
        service_label: view_usage_audit_interactions.service_label
        method_name: view_usage_audit_interactions.method_name
        model_name: view_usage_audit_interactions.model_name
        execution_status: view_usage_audit_interactions.execution_status
        ignore_jail_breaking_query: view_usage_audit_interactions.ignore_jail_breaking_query
      row: 15
      col: 0
      width: 12
      height: 8

    - name: chart_connector_feedback
      title: "Data Connector Performance: Thumbs-Up (LIKE) vs. Thumbs-Down (DISLIKE)"
      model: ge_agent_governance
      explore: ge_usage_audit_interactions
      type: looker_bar
      fields:
        - view_usage_audit_interactions.connector_type
        - view_usage_audit_interactions.likes_count
        - view_usage_audit_interactions.dislikes_count
      filters:
        view_usage_audit_interactions.connector_type: "-NONE,-NULL"
      sorts:
        - view_usage_audit_interactions.likes_count desc
      limit: 15
      show_view_names: false
      show_value_labels: true
      series_colors:
        view_usage_audit_interactions.likes_count: "#16a34a"
        view_usage_audit_interactions.dislikes_count: "#dc2626"
      listen:
        event_date: view_usage_audit_interactions.event_date
        engine_id: view_usage_audit_interactions.engine_id
        service_label: view_usage_audit_interactions.service_label
        method_name: view_usage_audit_interactions.method_name
        model_name: view_usage_audit_interactions.model_name
        execution_status: view_usage_audit_interactions.execution_status
        ignore_jail_breaking_query: view_usage_audit_interactions.ignore_jail_breaking_query
      row: 15
      col: 12
      width: 12
      height: 8

    # --- ROW 23: Forensic Audit Stream & Principal Risk Triage ---
    - name: tbl_live_usage_audit_stream
      title: "Live Usage Audit Stream (Principal, Prompt/Reply, Trace Tokens & Safety Badge)"
      model: ge_agent_governance
      explore: ge_usage_audit_interactions
      type: looker_grid
      fields:
        - view_usage_audit_interactions.event_ts_time
        - view_usage_audit_interactions.invoking_user_email
        - dim_gemini_agent_catalog.display_name
        - view_usage_audit_interactions.model_name
        - view_usage_audit_interactions.input_modality
        - view_usage_audit_interactions.user_query_text
        - view_usage_audit_interactions.service_reply_text
        - view_usage_audit_interactions.safety_audit_badge
        - view_usage_audit_interactions.total_input_tokens_sum
        - view_usage_audit_interactions.total_output_tokens_sum
        - view_usage_audit_interactions.trace
      sorts:
        - view_usage_audit_interactions.event_ts_time desc
      limit: 50
      show_view_names: false
      show_row_numbers: true
      size_to_fit: true
      table_theme: white
      listen:
        event_date: view_usage_audit_interactions.event_date
        engine_id: view_usage_audit_interactions.engine_id
        service_label: view_usage_audit_interactions.service_label
        method_name: view_usage_audit_interactions.method_name
        model_name: view_usage_audit_interactions.model_name
        execution_status: view_usage_audit_interactions.execution_status
        ignore_jail_breaking_query: view_usage_audit_interactions.ignore_jail_breaking_query
      row: 23
      col: 0
      width: 14
      height: 10

    - name: tbl_principal_safety_triage
      title: "Principal Risk & Failure Triage (Jailbreak Flags, Failures & Dislikes)"
      model: ge_agent_governance
      explore: ge_usage_audit_interactions
      type: looker_grid
      fields:
        - view_usage_audit_interactions.invoking_user_email
        - view_usage_audit_interactions.invoking_user_domain
        - view_usage_audit_interactions.interactions_count
        - view_usage_audit_interactions.jailbreak_flags_count
        - view_usage_audit_interactions.failed_turns_count
        - view_usage_audit_interactions.safety_or_error_rate_pct
        - view_usage_audit_interactions.dislikes_count
        - view_usage_audit_interactions.total_tokens_sum
      filters:
        view_usage_audit_interactions.invoking_user_email: "-NULL"
      sorts:
        - view_usage_audit_interactions.safety_or_error_count desc
      limit: 40
      show_view_names: false
      show_row_numbers: true
      size_to_fit: true
      table_theme: white
      listen:
        event_date: view_usage_audit_interactions.event_date
        engine_id: view_usage_audit_interactions.engine_id
        service_label: view_usage_audit_interactions.service_label
        method_name: view_usage_audit_interactions.method_name
        model_name: view_usage_audit_interactions.model_name
        execution_status: view_usage_audit_interactions.execution_status
        ignore_jail_breaking_query: view_usage_audit_interactions.ignore_jail_breaking_query
      row: 23
      col: 14
      width: 10
      height: 10
