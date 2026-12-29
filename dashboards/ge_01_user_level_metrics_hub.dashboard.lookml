- dashboard: ge_01_user_level_metrics_hub
  title: "GE 01 - User-Level Metrics (analytics:exportMetrics) & Seat Reclamation Hub"
  layout: newspaper
  preferred_viewer: dashboards-next
  crossfilter_enabled: true
  description: "Production executive dashboard backed by view_ge_user_metrics_export_harmonized (Discovery Engine analytics:exportMetrics filtered on surface IS NULL). Tracks seat utilization, 1P vs 2P/3P custom agent message mix, per-user adoption, and idle seats eligible for reclamation."

  filters:
    - name: date_window
      title: "Metrics Export Window"
      type: field_filter
      default_value: "30 day"
      allow_multiple_values: false
      required: false
      ui_config:
        type: relative_timeframes
        display: inline
      model: ge_agent_governance
      explore: ge_user_metrics
      field: view_ge_user_metrics_export_harmonized.metrics_date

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
      explore: ge_user_metrics
      field: view_ge_user_metrics_export_harmonized.engine_id

    - name: product_line
      title: "Product Line"
      type: field_filter
      default_value: ""
      allow_multiple_values: true
      required: false
      ui_config:
        type: checkboxes
        display: popover
      model: ge_agent_governance
      explore: ge_user_metrics
      field: view_ge_user_metrics_export_harmonized.product_line

    - name: active_status
      title: "Engagement Status"
      type: field_filter
      default_value: ""
      allow_multiple_values: true
      required: false
      ui_config:
        type: checkboxes
        display: popover
      model: ge_agent_governance
      explore: ge_user_metrics
      field: view_ge_user_metrics_export_harmonized.active_status

    - name: user_domain
      title: "User Email Domain"
      type: field_filter
      default_value: ""
      allow_multiple_values: true
      required: false
      ui_config:
        type: tag_list
        display: popover
      model: ge_agent_governance
      explore: ge_user_metrics
      field: view_ge_user_metrics_export_harmonized.user_domain

    - name: seat_price_usd
      title: "Monthly Seat Price (USD)"
      type: field_filter
      default_value: "30"
      allow_multiple_values: false
      required: false
      ui_config:
        type: advanced
        display: popover
      model: ge_agent_governance
      explore: ge_user_metrics
      field: view_ge_user_metrics_export_harmonized.monthly_seat_price_usd

  elements:
    - name: header_ge_01
      type: text
      title_text: ""
      subtitle_text: ""
      body_text: |
        <div style="background:linear-gradient(135deg,#0f172a 0%,#1e293b 55%,#1d4ed8 100%);color:#f8fafc;padding:16px 22px;border-radius:10px;border-left:5px solid #3b82f6;font-family:'Google Sans',Roboto,sans-serif;">
          <div style="display:flex;justify-content:space-between;align-items:center;flex-wrap:wrap;gap:12px;">
            <div>
              <div style="font-size:11px;letter-spacing:1.2px;text-transform:uppercase;color:#93c5fd;font-weight:700;">Production Telemetry &bull; analytics:exportMetrics (surface IS NULL Deduplicated)</div>
              <div style="font-size:20px;font-weight:700;margin-top:3px;">01 &mdash; User-Level Metrics &amp; Seat License Reclamation Hub</div>
              <div style="font-size:12px;color:#e2e8f0;margin-top:3px;">Measures active seat utilization, 1P vs. 2P/3P custom agent message volume, per-user adoption, and idle seats (&gt;=14d inactive) eligible for license reclamation.</div>
            </div>
            <div style="display:flex;gap:8px;flex-wrap:wrap;">
              <a href="/dashboards/ge_agent_governance::ge_01_user_level_metrics_hub" style="background:#2563eb;color:#ffffff;padding:7px 13px;border-radius:6px;text-decoration:none;font-size:12px;font-weight:700;">01 User-Level Metrics</a>
              <a href="/dashboards/ge_agent_governance::ge_02_usage_auditing_interaction_noc" style="background:#1e293b;color:#e2e8f0;padding:7px 13px;border-radius:6px;text-decoration:none;font-size:12px;font-weight:600;border:1px solid #60a5fa;">02 Usage Audit Logs NOC</a>
              <a href="/dashboards/ge_agent_governance::ge_03_bigquery_agent_finops_triage" style="background:#1e293b;color:#e2e8f0;padding:7px 13px;border-radius:6px;text-decoration:none;font-size:12px;font-weight:600;border:1px solid #60a5fa;">03 BigQuery Agent FinOps</a>
              <a href="/dashboards/ge_agent_governance::ge_04_low_code_agent_and_skills_governance" style="background:#1e293b;color:#e2e8f0;padding:7px 13px;border-radius:6px;text-decoration:none;font-size:12px;font-weight:600;border:1px solid #60a5fa;">04 Agent &amp; Skills Governance</a>
            </div>
          </div>
        </div>
      row: 0
      col: 0
      width: 24
      height: 3

    # --- ROW 3: 4 KPI Scorecards (width 6 each) ---
    - name: kpi_active_seat_utilization
      title: "Active Seat Utilization %"
      model: ge_agent_governance
      explore: ge_user_metrics
      type: single_value
      fields:
        - view_ge_user_metrics_export_harmonized.seat_utilization_rate_pct
        - view_ge_user_metrics_export_harmonized.distinct_active_users_count
      limit: 500
      custom_color_enabled: true
      show_single_value_title: true
      show_comparison: true
      comparison_type: value
      comparison_label: "Distinct Active Users"
      single_value_title: "ACTIVE SEAT UTILIZATION %"
      listen:
        date_window: view_ge_user_metrics_export_harmonized.metrics_date
        engine_id: view_ge_user_metrics_export_harmonized.engine_id
        product_line: view_ge_user_metrics_export_harmonized.product_line
        active_status: view_ge_user_metrics_export_harmonized.active_status
        user_domain: view_ge_user_metrics_export_harmonized.user_domain
        seat_price_usd: view_ge_user_metrics_export_harmonized.monthly_seat_price_usd
      row: 3
      col: 0
      width: 6
      height: 4

    - name: kpi_total_user_messages
      title: "Total User Messages (surface IS NULL)"
      model: ge_agent_governance
      explore: ge_user_metrics
      type: single_value
      fields:
        - view_ge_user_metrics_export_harmonized.total_messages_sum
        - view_ge_user_metrics_export_harmonized.avg_messages_per_active_user
      limit: 500
      custom_color_enabled: true
      show_single_value_title: true
      show_comparison: true
      comparison_type: value
      comparison_label: "Avg Messages / Active User"
      single_value_title: "TOTAL USER MESSAGES"
      listen:
        date_window: view_ge_user_metrics_export_harmonized.metrics_date
        engine_id: view_ge_user_metrics_export_harmonized.engine_id
        product_line: view_ge_user_metrics_export_harmonized.product_line
        active_status: view_ge_user_metrics_export_harmonized.active_status
        user_domain: view_ge_user_metrics_export_harmonized.user_domain
        seat_price_usd: view_ge_user_metrics_export_harmonized.monthly_seat_price_usd
      row: 3
      col: 6
      width: 6
      height: 4

    - name: kpi_custom_agent_share
      title: "Custom 2P/3P Agent Message Share %"
      model: ge_agent_governance
      explore: ge_user_metrics
      type: single_value
      fields:
        - view_ge_user_metrics_export_harmonized.custom_agent_message_share_pct
        - view_ge_user_metrics_export_harmonized.third_party_messages_sum
      limit: 500
      custom_color_enabled: true
      show_single_value_title: true
      show_comparison: true
      comparison_type: value
      comparison_label: "Custom Agent Messages"
      single_value_title: "CUSTOM 2P/3P AGENT SHARE %"
      listen:
        date_window: view_ge_user_metrics_export_harmonized.metrics_date
        engine_id: view_ge_user_metrics_export_harmonized.engine_id
        product_line: view_ge_user_metrics_export_harmonized.product_line
        active_status: view_ge_user_metrics_export_harmonized.active_status
        user_domain: view_ge_user_metrics_export_harmonized.user_domain
        seat_price_usd: view_ge_user_metrics_export_harmonized.monthly_seat_price_usd
      row: 3
      col: 12
      width: 6
      height: 4

    - name: kpi_reclaimable_seats
      title: "Reclaimable Idle Seats (>=14d)"
      model: ge_agent_governance
      explore: ge_user_metrics
      type: single_value
      fields:
        - view_ge_user_metrics_export_harmonized.distinct_reclaimable_seats_count
        - view_ge_user_metrics_export_harmonized.estimated_reclaimable_monthly_spend_usd
      limit: 500
      custom_color_enabled: true
      custom_color: "#d97706"
      show_single_value_title: true
      show_comparison: true
      comparison_type: value
      comparison_label: "Est. Monthly Reclaimable Spend"
      single_value_title: "RECLAIMABLE IDLE SEATS (>=14D)"
      listen:
        date_window: view_ge_user_metrics_export_harmonized.metrics_date
        engine_id: view_ge_user_metrics_export_harmonized.engine_id
        product_line: view_ge_user_metrics_export_harmonized.product_line
        active_status: view_ge_user_metrics_export_harmonized.active_status
        user_domain: view_ge_user_metrics_export_harmonized.user_domain
        seat_price_usd: view_ge_user_metrics_export_harmonized.monthly_seat_price_usd
      row: 3
      col: 18
      width: 6
      height: 4

    # --- ROW 7: Daily Trend & Product Line Mix ---
    - name: chart_daily_1p_vs_3p_messages
      title: "Daily 1P Built-In vs. Custom 2P/3P Agent Message Volume"
      model: ge_agent_governance
      explore: ge_user_metrics
      type: looker_area
      fields:
        - view_ge_user_metrics_export_harmonized.metrics_date
        - view_ge_user_metrics_export_harmonized.first_party_messages_sum
        - view_ge_user_metrics_export_harmonized.third_party_messages_sum
      sorts:
        - view_ge_user_metrics_export_harmonized.metrics_date asc
      limit: 500
      stacking: normal
      show_view_names: false
      x_axis_gridlines: false
      y_axis_gridlines: true
      show_y_axis_labels: true
      show_x_axis_ticks: true
      series_colors:
        view_ge_user_metrics_export_harmonized.first_party_messages_sum: "#3b82f6"
        view_ge_user_metrics_export_harmonized.third_party_messages_sum: "#10b981"
      listen:
        date_window: view_ge_user_metrics_export_harmonized.metrics_date
        engine_id: view_ge_user_metrics_export_harmonized.engine_id
        product_line: view_ge_user_metrics_export_harmonized.product_line
        active_status: view_ge_user_metrics_export_harmonized.active_status
        user_domain: view_ge_user_metrics_export_harmonized.user_domain
      row: 7
      col: 0
      width: 12
      height: 8

    - name: chart_product_line_messages_and_users
      title: "Message Volume & Distinct Active Users by Product Line"
      model: ge_agent_governance
      explore: ge_user_metrics
      type: looker_column
      fields:
        - view_ge_user_metrics_export_harmonized.product_line
        - view_ge_user_metrics_export_harmonized.total_messages_sum
        - view_ge_user_metrics_export_harmonized.distinct_active_users_count
      sorts:
        - view_ge_user_metrics_export_harmonized.total_messages_sum desc
      limit: 20
      show_view_names: false
      show_value_labels: true
      x_axis_gridlines: false
      y_axis_gridlines: true
      series_types:
        view_ge_user_metrics_export_harmonized.distinct_active_users_count: line
      y_axes:
        - label: "Total Messages"
          orientation: left
          series:
            - id: view_ge_user_metrics_export_harmonized.total_messages_sum
              name: "Total User Messages"
          showLabels: true
          showValues: true
        - label: "Distinct Active Users"
          orientation: right
          series:
            - id: view_ge_user_metrics_export_harmonized.distinct_active_users_count
              name: "Active Users"
          showLabels: true
          showValues: true
      series_colors:
        view_ge_user_metrics_export_harmonized.total_messages_sum: "#2563eb"
        view_ge_user_metrics_export_harmonized.distinct_active_users_count: "#f59e0b"
      listen:
        date_window: view_ge_user_metrics_export_harmonized.metrics_date
        engine_id: view_ge_user_metrics_export_harmonized.engine_id
        product_line: view_ge_user_metrics_export_harmonized.product_line
        active_status: view_ge_user_metrics_export_harmonized.active_status
        user_domain: view_ge_user_metrics_export_harmonized.user_domain
      row: 7
      col: 12
      width: 12
      height: 8

    # --- ROW 15: Engagement Status & Top Agents ---
    - name: chart_engagement_by_engine
      title: "User Engagement Classification (ACTIVE / AT_RISK / CHURNED) by Engine"
      model: ge_agent_governance
      explore: ge_user_metrics
      type: looker_bar
      fields:
        - view_ge_user_metrics_export_harmonized.engine_id
        - view_ge_user_metrics_export_harmonized.active_status
        - view_ge_user_metrics_export_harmonized.distinct_observed_users_count
      pivots:
        - view_ge_user_metrics_export_harmonized.active_status
      filters:
        view_ge_user_metrics_export_harmonized.is_user_level_row: "yes"
        view_ge_user_metrics_export_harmonized.engine_id: "-NULL"
      sorts:
        - view_ge_user_metrics_export_harmonized.engine_id asc
      limit: 50
      stacking: normal
      show_view_names: false
      show_value_labels: true
      series_colors:
        ACTIVE - view_ge_user_metrics_export_harmonized.distinct_observed_users_count: "#16a34a"
        AT_RISK - view_ge_user_metrics_export_harmonized.distinct_observed_users_count: "#f59e0b"
        CHURNED - view_ge_user_metrics_export_harmonized.distinct_observed_users_count: "#dc2626"
      listen:
        date_window: view_ge_user_metrics_export_harmonized.metrics_date
        engine_id: view_ge_user_metrics_export_harmonized.engine_id
        product_line: view_ge_user_metrics_export_harmonized.product_line
        active_status: view_ge_user_metrics_export_harmonized.active_status
        user_domain: view_ge_user_metrics_export_harmonized.user_domain
      row: 15
      col: 0
      width: 12
      height: 8

    - name: chart_top_agents_export_metrics
      title: "Top 10 Agents by Exported Message Volume"
      model: ge_agent_governance
      explore: ge_user_metrics
      type: looker_bar
      fields:
        - view_ge_user_metrics_export_harmonized.agent_display_name
        - view_ge_user_metrics_export_harmonized.total_messages_sum
        - view_ge_user_metrics_export_harmonized.distinct_active_users_count
      filters:
        view_ge_user_metrics_export_harmonized.agent_display_name: "-NULL"
      sorts:
        - view_ge_user_metrics_export_harmonized.total_messages_sum desc
      limit: 10
      show_view_names: false
      show_value_labels: true
      series_colors:
        view_ge_user_metrics_export_harmonized.total_messages_sum: "#4f46e5"
        view_ge_user_metrics_export_harmonized.distinct_active_users_count: "#10b981"
      listen:
        date_window: view_ge_user_metrics_export_harmonized.metrics_date
        engine_id: view_ge_user_metrics_export_harmonized.engine_id
        product_line: view_ge_user_metrics_export_harmonized.product_line
        active_status: view_ge_user_metrics_export_harmonized.active_status
        user_domain: view_ge_user_metrics_export_harmonized.user_domain
      row: 15
      col: 12
      width: 12
      height: 8

    # --- ROW 23: Analytics Agents Tab Leaderboard (30-Day Active Users & Monthly Chat Sessions) ---
    - name: chart_agent_30d_active_users_leaderboard
      title: "Agent Leaderboard: 30-Day Active Users (Agents Tab Export)"
      model: ge_agent_governance
      explore: ge_user_metrics
      type: looker_bar
      fields:
        - view_ge_user_metrics_export_harmonized.agent_display_name
        - view_ge_user_metrics_export_harmonized.agent_active_users_30d_sum
      filters:
        view_ge_user_metrics_export_harmonized.agent_display_name: "-NULL"
        view_ge_user_metrics_export_harmonized.agent_active_users_30d_sum: ">0"
      sorts:
        - view_ge_user_metrics_export_harmonized.agent_active_users_30d_sum desc
      limit: 10
      show_view_names: false
      show_value_labels: true
      series_colors:
        view_ge_user_metrics_export_harmonized.agent_active_users_30d_sum: "#0d9488"
      listen:
        date_window: view_ge_user_metrics_export_harmonized.metrics_date
        engine_id: view_ge_user_metrics_export_harmonized.engine_id
        product_line: view_ge_user_metrics_export_harmonized.product_line
        active_status: view_ge_user_metrics_export_harmonized.active_status
        user_domain: view_ge_user_metrics_export_harmonized.user_domain
      row: 23
      col: 0
      width: 12
      height: 8

    - name: chart_agent_monthly_chat_sessions_leaderboard
      title: "Agent Leaderboard: Monthly Chat Sessions (Agents Tab Export)"
      model: ge_agent_governance
      explore: ge_user_metrics
      type: looker_bar
      fields:
        - view_ge_user_metrics_export_harmonized.agent_display_name
        - view_ge_user_metrics_export_harmonized.agent_monthly_chat_sessions_sum
      filters:
        view_ge_user_metrics_export_harmonized.agent_display_name: "-NULL"
        view_ge_user_metrics_export_harmonized.agent_monthly_chat_sessions_sum: ">0"
      sorts:
        - view_ge_user_metrics_export_harmonized.agent_monthly_chat_sessions_sum desc
      limit: 10
      show_view_names: false
      show_value_labels: true
      series_colors:
        view_ge_user_metrics_export_harmonized.agent_monthly_chat_sessions_sum: "#4f46e5"
      listen:
        date_window: view_ge_user_metrics_export_harmonized.metrics_date
        engine_id: view_ge_user_metrics_export_harmonized.engine_id
        product_line: view_ge_user_metrics_export_harmonized.product_line
        active_status: view_ge_user_metrics_export_harmonized.active_status
        user_domain: view_ge_user_metrics_export_harmonized.user_domain
      row: 23
      col: 12
      width: 12
      height: 8

    # --- ROW 31: Power User Leaderboard & Seat Reclamation Queue ---
    - name: tbl_user_adoption_leaderboard
      title: "User-Level Adoption Leaderboard (1P Built-In vs. Custom 2P/3P Agent Messages)"
      model: ge_agent_governance
      explore: ge_user_metrics
      type: looker_grid
      fields:
        - view_ge_user_metrics_export_harmonized.user_email_id
        - view_ge_user_metrics_export_harmonized.user_domain
        - view_ge_user_metrics_export_harmonized.engine_id
        - view_ge_user_metrics_export_harmonized.total_messages_sum
        - view_ge_user_metrics_export_harmonized.first_party_messages_sum
        - view_ge_user_metrics_export_harmonized.third_party_messages_sum
        - view_ge_user_metrics_export_harmonized.custom_agent_message_share_pct
      filters:
        view_ge_user_metrics_export_harmonized.is_user_level_row: "yes"
        view_ge_user_metrics_export_harmonized.user_email_id: "-NULL"
      sorts:
        - view_ge_user_metrics_export_harmonized.total_messages_sum desc
      limit: 50
      show_view_names: false
      show_row_numbers: true
      size_to_fit: true
      table_theme: white
      listen:
        date_window: view_ge_user_metrics_export_harmonized.metrics_date
        engine_id: view_ge_user_metrics_export_harmonized.engine_id
        product_line: view_ge_user_metrics_export_harmonized.product_line
        active_status: view_ge_user_metrics_export_harmonized.active_status
        user_domain: view_ge_user_metrics_export_harmonized.user_domain
      row: 31
      col: 0
      width: 12
      height: 9

    - name: tbl_seat_reclamation_queue
      title: "Dormant & Churned Seat Reclamation Queue (days_since_last_active)"
      model: ge_agent_governance
      explore: ge_user_metrics
      type: looker_grid
      fields:
        - view_ge_user_metrics_export_harmonized.user_email_id
        - view_ge_user_metrics_export_harmonized.engine_id
        - view_ge_user_metrics_export_harmonized.active_status_badge
        - view_ge_user_metrics_export_harmonized.derived_last_active_date
        - view_ge_user_metrics_export_harmonized.avg_days_since_last_active
        - view_ge_user_metrics_export_harmonized.total_messages_sum
        - view_ge_user_metrics_export_harmonized.estimated_reclaimable_monthly_spend_usd
      filters:
        view_ge_user_metrics_export_harmonized.is_user_level_row: "yes"
        view_ge_user_metrics_export_harmonized.user_email_id: "-NULL"
      sorts:
        - view_ge_user_metrics_export_harmonized.avg_days_since_last_active desc
      limit: 50
      show_view_names: false
      show_row_numbers: true
      size_to_fit: true
      table_theme: white
      listen:
        date_window: view_ge_user_metrics_export_harmonized.metrics_date
        engine_id: view_ge_user_metrics_export_harmonized.engine_id
        product_line: view_ge_user_metrics_export_harmonized.product_line
        active_status: view_ge_user_metrics_export_harmonized.active_status
        user_domain: view_ge_user_metrics_export_harmonized.user_domain
        seat_price_usd: view_ge_user_metrics_export_harmonized.monthly_seat_price_usd
      row: 31
      col: 12
      width: 12
      height: 9
