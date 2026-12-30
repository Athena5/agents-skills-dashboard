- dashboard: ge_04_low_code_agent_and_skills_governance
  title: "GE 04 - Low-Code Agent & Skills Lifecycle, IAM Roles & Invocation Governance"
  layout: newspaper
  preferred_viewer: dashboards-next
  crossfilter_enabled: true
  description: "Production Enterprise Low-Code Agent & Skills Governance dashboard backed by view_agent_governance_summary, dim_gemini_agent_permissions, dim_gemini_agent_iam_proposals, fct_gemini_agent_invocations, and fct_skill_invocations. Covers all required metadata, Review Pending State, Author Email, Member Types, IAM Roles (Agent Owner, Agent User, Agent Editor, Agent Viewer), and runtime invocations."

  tabs:
    - name: agent_governance_tab
      label: "Low-Code Agent Governance"
    - name: iam_roles_and_reviews_tab
      label: "IAM Roles, Member Types & Pending Reviews"
    - name: skills_governance_tab
      label: "Skills Governance & Invocations"

  filters:
    - name: resource_category_filter
      title: "Resource Category (AGENT / SKILL)"
      type: field_filter
      default_value: ""
      allow_multiple_values: true
      required: false
      ui_config:
        type: button_group
        display: inline
      model: ge_agent_governance
      explore: ge_agent_and_skill_governance
      field: view_agent_governance_summary.resource_category

    - name: agent_type_filter
      title: "Agent / Skill Type"
      type: field_filter
      default_value: ""
      allow_multiple_values: true
      required: false
      ui_config:
        type: tag_list
        display: inline
      model: ge_agent_governance
      explore: ge_agent_and_skill_governance
      field: view_agent_governance_summary.agent_type

    - name: agent_state_filter
      title: "Agent State"
      type: field_filter
      default_value: ""
      allow_multiple_values: true
      required: false
      ui_config:
        type: checkboxes
        display: popover
      model: ge_agent_governance
      explore: ge_agent_and_skill_governance
      field: view_agent_governance_summary.agent_state

    - name: review_pending_state_filter
      title: "Review Pending State"
      type: field_filter
      default_value: ""
      allow_multiple_values: true
      required: false
      ui_config:
        type: checkboxes
        display: popover
      model: ge_agent_governance
      explore: ge_agent_and_skill_governance
      field: view_agent_governance_summary.review_pending_state

    - name: author_email_filter
      title: "Author Email"
      type: field_filter
      default_value: ""
      allow_multiple_values: true
      required: false
      ui_config:
        type: tag_list
        display: popover
      model: ge_agent_governance
      explore: ge_agent_and_skill_governance
      field: view_agent_governance_summary.author_email

    - name: member_type_filter
      title: "IAM Member Type"
      type: field_filter
      default_value: ""
      allow_multiple_values: true
      required: false
      ui_config:
        type: checkboxes
        display: popover
      model: ge_agent_governance
      explore: ge_agent_and_skill_governance
      field: dim_gemini_agent_permissions.member_type

    - name: role_display_name_filter
      title: "IAM Role (Agent Owner / User / Editor / Viewer)"
      type: field_filter
      default_value: ""
      allow_multiple_values: true
      required: false
      ui_config:
        type: checkboxes
        display: popover
      model: ge_agent_governance
      explore: ge_agent_and_skill_governance
      field: dim_gemini_agent_permissions.role_display_name

  elements:
    # =========================================================================
    # TAB 1: LOW-CODE AGENT GOVERNANCE (Independent grid starting at row 0)
    # =========================================================================
    - name: header_ge_04_agents
      type: text
      tab_name: agent_governance_tab
      title_text: ""
      subtitle_text: ""
      body_text: |
        <div style="background:linear-gradient(135deg,#0f172a 0%,#1e1b4b 60%,#7f1d1d 100%);color:#ffffff;padding:16px 22px;border-radius:10px;border-left:5px solid #ef4444;font-family:'Google Sans',Roboto,sans-serif;">
          <div style="display:flex;justify-content:space-between;align-items:center;flex-wrap:wrap;gap:12px;">
            <div>
              <div style="font-size:11px;font-weight:700;letter-spacing:1.2px;text-transform:uppercase;color:#fca5a5;">Production Governance Mart &bull; v1alpha AgentService Snapshots + Cloud Logging + Audit Logs</div>
              <div style="font-size:20px;font-weight:700;margin-top:3px;">04 &mdash; Low-Code Agent &amp; Skills Lifecycle, IAM Sharing &amp; Invocation Governance</div>
              <div style="font-size:12px;color:#cbd5e1;margin-top:3px;">Tracks Agent/Skill ID, Display Name, Description, Type, State, Created/Updated Dates, Review Pending State, Author Email, Member Types, IAM Roles, and Runtime Invocations.</div>
            </div>
            <div style="display:flex;gap:8px;flex-wrap:wrap;">
              <a href="/dashboards/ge_agent_governance::ge_01_user_level_metrics_hub" style="background:#334155;color:#f8fafc;padding:7px 13px;border-radius:6px;font-weight:600;font-size:12px;text-decoration:none;">01 User-Level Metrics</a>
              <a href="/dashboards/ge_agent_governance::ge_02_usage_auditing_interaction_noc" style="background:#334155;color:#f8fafc;padding:7px 13px;border-radius:6px;font-weight:600;font-size:12px;text-decoration:none;">02 Usage Audit Logs NOC</a>
              <a href="/dashboards/ge_agent_governance::ge_03_bigquery_agent_finops_triage" style="background:#334155;color:#f8fafc;padding:7px 13px;border-radius:6px;font-weight:600;font-size:12px;text-decoration:none;">03 BigQuery Agent FinOps</a>
              <a href="/dashboards/ge_agent_governance::ge_04_low_code_agent_and_skills_governance" style="background:#ef4444;color:#ffffff;padding:7px 13px;border-radius:6px;font-weight:700;font-size:12px;text-decoration:none;">04 Agent &amp; Skills Governance</a>
            </div>
          </div>
        </div>
      row: 0
      col: 0
      width: 24
      height: 3

    # --- ROW 3: 5 Executive KPI Scorecards (widths 5, 5, 5, 5, 4 = 24) ---
    - name: kpi_01_total_agents
      title: "Total Cataloged Agents & Skills"
      tab_name: agent_governance_tab
      model: ge_agent_governance
      explore: ge_agent_and_skill_governance
      type: single_value
      fields:
        - view_agent_governance_summary.total_resources_count
        - view_agent_governance_summary.active_creators_count
      show_single_value_title: true
      show_comparison: true
      comparison_type: value
      comparison_label: "Distinct Authors"
      single_value_title: "TOTAL AGENTS & SKILLS"
      listen:
        resource_category_filter: view_agent_governance_summary.resource_category
        agent_type_filter: view_agent_governance_summary.agent_type
        agent_state_filter: view_agent_governance_summary.agent_state
        review_pending_state_filter: view_agent_governance_summary.review_pending_state
        author_email_filter: view_agent_governance_summary.author_email
        member_type_filter: dim_gemini_agent_permissions.member_type
        role_display_name_filter: dim_gemini_agent_permissions.role_display_name
      row: 3
      col: 0
      width: 5
      height: 4

    - name: kpi_02_total_invocations
      title: "Total Enterprise Invocations"
      tab_name: agent_governance_tab
      model: ge_agent_governance
      explore: ge_agent_and_skill_governance
      type: single_value
      fields:
        - view_agent_governance_summary.total_invocations_sum
        - view_agent_governance_summary.peer_invocation_share_pct
      show_single_value_title: true
      show_comparison: true
      comparison_type: value
      comparison_label: "Peer (Non-Author) Share %"
      single_value_title: "TOTAL INVOCATIONS"
      listen:
        resource_category_filter: view_agent_governance_summary.resource_category
        agent_type_filter: view_agent_governance_summary.agent_type
        agent_state_filter: view_agent_governance_summary.agent_state
        review_pending_state_filter: view_agent_governance_summary.review_pending_state
        author_email_filter: view_agent_governance_summary.author_email
        member_type_filter: dim_gemini_agent_permissions.member_type
        role_display_name_filter: dim_gemini_agent_permissions.role_display_name
      row: 3
      col: 5
      width: 5
      height: 4

    - name: kpi_03_active_last_30d_pct
      title: "Active Rate (Last 30 Days %)"
      tab_name: agent_governance_tab
      model: ge_agent_governance
      explore: ge_agent_and_skill_governance
      type: single_value
      fields:
        - view_agent_governance_summary.active_last_30d_pct
        - view_agent_governance_summary.active_last_30d_count
      custom_color_enabled: true
      custom_color: "#16a34a"
      show_single_value_title: true
      show_comparison: true
      comparison_type: value
      comparison_label: "Active Resources (>=1 Call in 30d)"
      single_value_title: "ACTIVE RATE (LAST 30D %)"
      listen:
        resource_category_filter: view_agent_governance_summary.resource_category
        agent_type_filter: view_agent_governance_summary.agent_type
        agent_state_filter: view_agent_governance_summary.agent_state
        review_pending_state_filter: view_agent_governance_summary.review_pending_state
        author_email_filter: view_agent_governance_summary.author_email
        member_type_filter: dim_gemini_agent_permissions.member_type
        role_display_name_filter: dim_gemini_agent_permissions.role_display_name
      row: 3
      col: 10
      width: 5
      height: 4

    - name: kpi_04_unused_orphans
      title: "Unused / Orphaned (0 Calls)"
      tab_name: agent_governance_tab
      model: ge_agent_governance
      explore: ge_agent_and_skill_governance
      type: single_value
      fields:
        - view_agent_governance_summary.unused_orphaned_count
        - view_agent_governance_summary.shelfware_risk_count
      custom_color_enabled: true
      custom_color: "#d97706"
      show_single_value_title: true
      show_comparison: true
      comparison_type: value
      comparison_label: "Shelfware Risk (>30d & 0 Calls)"
      single_value_title: "UNUSED / ORPHANED (0 CALLS)"
      listen:
        resource_category_filter: view_agent_governance_summary.resource_category
        agent_type_filter: view_agent_governance_summary.agent_type
        agent_state_filter: view_agent_governance_summary.agent_state
        review_pending_state_filter: view_agent_governance_summary.review_pending_state
        author_email_filter: view_agent_governance_summary.author_email
        member_type_filter: dim_gemini_agent_permissions.member_type
        role_display_name_filter: dim_gemini_agent_permissions.role_display_name
      row: 3
      col: 15
      width: 5
      height: 4

    - name: kpi_05_pending_review
      title: "Pending Governance Review"
      tab_name: agent_governance_tab
      model: ge_agent_governance
      explore: ge_agent_and_skill_governance
      type: single_value
      fields:
        - view_agent_governance_summary.pending_governance_review_count
        - view_agent_governance_summary.oversharing_risk_count
      custom_color_enabled: true
      custom_color: "#dc2626"
      show_single_value_title: true
      show_comparison: true
      comparison_type: value
      comparison_label: "Oversharing Risk Count"
      single_value_title: "PENDING GOVERNANCE REVIEW"
      listen:
        resource_category_filter: view_agent_governance_summary.resource_category
        agent_type_filter: view_agent_governance_summary.agent_type
        agent_state_filter: view_agent_governance_summary.agent_state
        review_pending_state_filter: view_agent_governance_summary.review_pending_state
        author_email_filter: view_agent_governance_summary.author_email
        member_type_filter: dim_gemini_agent_permissions.member_type
        role_display_name_filter: dim_gemini_agent_permissions.role_display_name
      row: 3
      col: 20
      width: 4
      height: 4

    # --- ROW 7: Top 10 Most Invoked & Top 10 Most Shared Hotspots ---
    - name: viz_01_top_10_most_invoked
      title: "Top 10 Most Invoked Agents & Skills (Peer vs. Self vs. Unattributed)"
      tab_name: agent_governance_tab
      model: ge_agent_governance
      explore: ge_agent_and_skill_governance
      type: looker_bar
      fields:
        - view_agent_governance_summary.agent_id_with_name
        - view_agent_governance_summary.total_peer_invocations_sum
        - view_agent_governance_summary.total_self_invocations_sum
        - view_agent_governance_summary.total_unattributed_invocations_sum
        - view_agent_governance_summary.total_invocations_sum
      filters:
        view_agent_governance_summary.total_invocations_sum: ">0"
      sorts:
        - view_agent_governance_summary.total_invocations_sum desc
      limit: 10
      stacking: normal
      show_view_names: false
      show_value_labels: true
      hidden_fields:
        - view_agent_governance_summary.total_invocations_sum
      series_colors:
        view_agent_governance_summary.total_peer_invocations_sum: "#2563eb"
        view_agent_governance_summary.total_self_invocations_sum: "#93c5fd"
        view_agent_governance_summary.total_unattributed_invocations_sum: "#94a3b8"
      listen:
        resource_category_filter: view_agent_governance_summary.resource_category
        agent_type_filter: view_agent_governance_summary.agent_type
        agent_state_filter: view_agent_governance_summary.agent_state
        review_pending_state_filter: view_agent_governance_summary.review_pending_state
        author_email_filter: view_agent_governance_summary.author_email
        member_type_filter: dim_gemini_agent_permissions.member_type
        role_display_name_filter: dim_gemini_agent_permissions.role_display_name
      row: 7
      col: 0
      width: 12
      height: 8

    - name: viz_05_top_10_most_shared
      title: "Top 10 Most Shared Agents & Skills (Users, Groups & Broad Access)"
      tab_name: agent_governance_tab
      model: ge_agent_governance
      explore: ge_agent_and_skill_governance
      type: looker_bar
      fields:
        - view_agent_governance_summary.agent_id_with_name
        - view_agent_governance_summary.shared_users_sum
        - view_agent_governance_summary.shared_groups_sum
        - view_agent_governance_summary.shared_broad_principals_sum
        - view_agent_governance_summary.total_shared_members_sum
      filters:
        view_agent_governance_summary.total_shared_members_sum: ">0"
      sorts:
        - view_agent_governance_summary.total_shared_members_sum desc
      limit: 10
      stacking: normal
      show_view_names: false
      show_value_labels: true
      hidden_fields:
        - view_agent_governance_summary.total_shared_members_sum
      series_colors:
        view_agent_governance_summary.shared_users_sum: "#2563eb"
        view_agent_governance_summary.shared_groups_sum: "#7c3aed"
        view_agent_governance_summary.shared_broad_principals_sum: "#f59e0b"
      listen:
        resource_category_filter: view_agent_governance_summary.resource_category
        agent_type_filter: view_agent_governance_summary.agent_type
        agent_state_filter: view_agent_governance_summary.agent_state
        review_pending_state_filter: view_agent_governance_summary.review_pending_state
        author_email_filter: view_agent_governance_summary.author_email
        member_type_filter: dim_gemini_agent_permissions.member_type
        role_display_name_filter: dim_gemini_agent_permissions.role_display_name
      row: 7
      col: 12
      width: 12
      height: 8

    # --- ROW 15: Analytics Agents-Tab Leaderboard Parity (30-Day Active Users & Monthly Chat Sessions) ---
    - name: viz_06_agent_30d_active_users
      title: "30-Day Active Users by Agent & Skill (Top 10 Leaderboard)"
      tab_name: agent_governance_tab
      model: ge_agent_governance
      explore: ge_agent_and_skill_governance
      type: looker_bar
      fields:
        - view_agent_governance_summary.agent_id_with_name
        - view_agent_governance_summary.active_users_last_30d_sum
      filters:
        view_agent_governance_summary.active_users_last_30d_sum: ">0"
      sorts:
        - view_agent_governance_summary.active_users_last_30d_sum desc
      limit: 10
      show_view_names: false
      show_value_labels: true
      series_colors:
        view_agent_governance_summary.active_users_last_30d_sum: "#0d9488"
      listen:
        resource_category_filter: view_agent_governance_summary.resource_category
        agent_type_filter: view_agent_governance_summary.agent_type
        agent_state_filter: view_agent_governance_summary.agent_state
        review_pending_state_filter: view_agent_governance_summary.review_pending_state
        author_email_filter: view_agent_governance_summary.author_email
        member_type_filter: dim_gemini_agent_permissions.member_type
        role_display_name_filter: dim_gemini_agent_permissions.role_display_name
      row: 15
      col: 0
      width: 12
      height: 8

    - name: viz_07_agent_monthly_chat_sessions
      title: "Monthly Chat Sessions by Agent & Skill (Top 10 Leaderboard)"
      tab_name: agent_governance_tab
      model: ge_agent_governance
      explore: ge_agent_and_skill_governance
      type: looker_bar
      fields:
        - view_agent_governance_summary.agent_id_with_name
        - view_agent_governance_summary.monthly_chat_sessions_sum
      filters:
        view_agent_governance_summary.monthly_chat_sessions_sum: ">0"
      sorts:
        - view_agent_governance_summary.monthly_chat_sessions_sum desc
      limit: 10
      show_view_names: false
      show_value_labels: true
      series_colors:
        view_agent_governance_summary.monthly_chat_sessions_sum: "#4f46e5"
      listen:
        resource_category_filter: view_agent_governance_summary.resource_category
        agent_type_filter: view_agent_governance_summary.agent_type
        agent_state_filter: view_agent_governance_summary.agent_state
        review_pending_state_filter: view_agent_governance_summary.review_pending_state
        author_email_filter: view_agent_governance_summary.author_email
        member_type_filter: dim_gemini_agent_permissions.member_type
        role_display_name_filter: dim_gemini_agent_permissions.role_display_name
      row: 15
      col: 12
      width: 12
      height: 8

    # --- ROW 23: 30-Day Runtime Trend & Inventory by Type/State ---
    - name: viz_02_daily_invocations_by_type
      title: "30-Day Daily Runtime Invocations by Agent Type"
      tab_name: agent_governance_tab
      model: ge_agent_governance
      explore: ge_agent_runtime_invocations
      type: looker_area
      fields:
        - fct_gemini_agent_invocations.event_date
        - dim_gemini_agent_catalog.agent_type
        - fct_gemini_agent_invocations.invocations_count
      pivots:
        - dim_gemini_agent_catalog.agent_type
      filters:
        fct_gemini_agent_invocations.event_date: "30 days"
        dim_gemini_agent_catalog.agent_type: "-NULL"
      sorts:
        - fct_gemini_agent_invocations.event_date asc
      limit: 500
      stacking: normal
      show_view_names: false
      interpolation: monotone
      listen:
        resource_category_filter: dim_gemini_agent_catalog.resource_category
        agent_type_filter: dim_gemini_agent_catalog.agent_type
        agent_state_filter: dim_gemini_agent_catalog.agent_state
        review_pending_state_filter: dim_gemini_agent_catalog.review_pending_state
        author_email_filter: dim_gemini_agent_catalog.author_email
      row: 23
      col: 0
      width: 12
      height: 8

    - name: viz_03_agents_by_type_and_state
      title: "Catalog Inventory by Agent Type & Operational State"
      tab_name: agent_governance_tab
      model: ge_agent_governance
      explore: ge_agent_and_skill_governance
      type: looker_bar
      fields:
        - view_agent_governance_summary.agent_type
        - view_agent_governance_summary.agent_state
        - view_agent_governance_summary.total_resources_count
      pivots:
        - view_agent_governance_summary.agent_state
      sorts:
        - view_agent_governance_summary.agent_type asc
      limit: 20
      stacking: normal
      show_view_names: false
      show_value_labels: true
      listen:
        resource_category_filter: view_agent_governance_summary.resource_category
        agent_type_filter: view_agent_governance_summary.agent_type
        agent_state_filter: view_agent_governance_summary.agent_state
        review_pending_state_filter: view_agent_governance_summary.review_pending_state
        author_email_filter: view_agent_governance_summary.author_email
        member_type_filter: dim_gemini_agent_permissions.member_type
        role_display_name_filter: dim_gemini_agent_permissions.role_display_name
      row: 23
      col: 12
      width: 12
      height: 8

    # --- ROW 31: Sharing Breadth Distribution ---
    - name: viz_04_sharing_distribution
      title: "IAM Sharing Distribution (Solo vs. Team 2–10 vs. Broad Enterprise 10+)"
      tab_name: agent_governance_tab
      model: ge_agent_governance
      explore: ge_agent_and_skill_governance
      type: looker_column
      fields:
        - view_agent_governance_summary.sharing_distribution_bucket
        - view_agent_governance_summary.total_resources_count
        - view_agent_governance_summary.total_invocations_sum
      sorts:
        - view_agent_governance_summary.sharing_distribution_bucket asc
      limit: 10
      show_view_names: false
      show_value_labels: true
      series_types:
        view_agent_governance_summary.total_invocations_sum: line
      y_axes:
        - label: "Agent / Skill Count"
          orientation: left
          series:
            - id: view_agent_governance_summary.total_resources_count
              name: "Total Agents & Skills"
          showLabels: true
          showValues: true
        - label: "Total Invocations"
          orientation: right
          series:
            - id: view_agent_governance_summary.total_invocations_sum
              name: "Total Invocations"
          showLabels: true
          showValues: true
      series_colors:
        view_agent_governance_summary.total_resources_count: "#4f46e5"
        view_agent_governance_summary.total_invocations_sum: "#dc2626"
      listen:
        resource_category_filter: view_agent_governance_summary.resource_category
        agent_type_filter: view_agent_governance_summary.agent_type
        agent_state_filter: view_agent_governance_summary.agent_state
        review_pending_state_filter: view_agent_governance_summary.review_pending_state
        author_email_filter: view_agent_governance_summary.author_email
        member_type_filter: dim_gemini_agent_permissions.member_type
        role_display_name_filter: dim_gemini_agent_permissions.role_display_name
      row: 31
      col: 0
      width: 24
      height: 8

    # --- ROW 39: Complete 12-Requirement Agent Inventory & Governance Grid ---
    - name: tbl_01_full_agent_inventory_grid
      title: "Complete Low-Code Agent & Skills Inventory (All 12 Governance Fields)"
      tab_name: agent_governance_tab
      model: ge_agent_governance
      explore: ge_agent_and_skill_governance
      type: looker_grid
      fields:
        - view_agent_governance_summary.agent_id
        - view_agent_governance_summary.resource_category
        - view_agent_governance_summary.display_name
        - view_agent_governance_summary.description
        - view_agent_governance_summary.agent_type
        - view_agent_governance_summary.agent_state_badge
        - view_agent_governance_summary.created_cal_date
        - view_agent_governance_summary.last_updated_cal_date
        - view_agent_governance_summary.review_pending_state_badge
        - view_agent_governance_summary.author_email
        - view_agent_governance_summary.member_types_list
        - view_agent_governance_summary.roles_summary
        - view_agent_governance_summary.total_shared_members_sum
        - view_agent_governance_summary.total_invocations_sum
        - view_agent_governance_summary.active_users_last_30d_sum
        - view_agent_governance_summary.monthly_chat_sessions_sum
        - view_agent_governance_summary.peer_invocation_share_pct
        - view_agent_governance_summary.execution_success_rate_pct
        - view_agent_governance_summary.last_invoked_ts_time
      sorts:
        - view_agent_governance_summary.total_invocations_sum desc
      limit: 200
      show_view_names: false
      show_row_numbers: true
      truncate_text: false
      size_to_fit: true
      table_theme: white
      listen:
        resource_category_filter: view_agent_governance_summary.resource_category
        agent_type_filter: view_agent_governance_summary.agent_type
        agent_state_filter: view_agent_governance_summary.agent_state
        review_pending_state_filter: view_agent_governance_summary.review_pending_state
        author_email_filter: view_agent_governance_summary.author_email
        member_type_filter: dim_gemini_agent_permissions.member_type
        role_display_name_filter: dim_gemini_agent_permissions.role_display_name
      row: 39
      col: 0
      width: 24
      height: 11

    # --- ROW 50: Governance Risk & Shelfware Triage Grid ---
    - name: tbl_02_shelfware_and_risk_triage_grid
      title: "Governance Risk Triage: Pending Review High-Reach, Oversharing & Shelfware (>30d / >60d Unused)"
      tab_name: agent_governance_tab
      model: ge_agent_governance
      explore: ge_agent_and_skill_governance
      type: looker_grid
      fields:
        - view_agent_governance_summary.shelfware_status_badge
        - view_agent_governance_summary.agent_id
        - view_agent_governance_summary.display_name
        - view_agent_governance_summary.author_email
        - view_agent_governance_summary.agent_type
        - view_agent_governance_summary.agent_state_badge
        - view_agent_governance_summary.review_pending_state_badge
        - view_agent_governance_summary.sharing_config_scope
        - view_agent_governance_summary.observability_enabled
        - view_agent_governance_summary.created_cal_date
        - view_agent_governance_summary.days_since_last_invocation
        - view_agent_governance_summary.total_shared_members_sum
        - view_agent_governance_summary.total_invocations_sum
      sorts:
        - view_agent_governance_summary.total_shared_members_sum desc
        - view_agent_governance_summary.days_since_last_invocation desc
      limit: 100
      show_view_names: false
      show_row_numbers: true
      truncate_text: false
      size_to_fit: true
      table_theme: white
      listen:
        resource_category_filter: view_agent_governance_summary.resource_category
        agent_type_filter: view_agent_governance_summary.agent_type
        agent_state_filter: view_agent_governance_summary.agent_state
        review_pending_state_filter: view_agent_governance_summary.review_pending_state
        author_email_filter: view_agent_governance_summary.author_email
        member_type_filter: dim_gemini_agent_permissions.member_type
        role_display_name_filter: dim_gemini_agent_permissions.role_display_name
      row: 50
      col: 0
      width: 24
      height: 9

    # =========================================================================
    # TAB 2: IAM ROLES, MEMBER TYPES & PENDING REVIEWS (Starts at row 0)
    # =========================================================================
    - name: header_ge_04_iam
      type: text
      tab_name: iam_roles_and_reviews_tab
      title_text: ""
      subtitle_text: ""
      body_text: |
        <div style="background:linear-gradient(135deg,#0f172a 0%,#4c1d95 100%);color:#ffffff;padding:16px 22px;border-radius:10px;border-left:5px solid #8b5cf6;font-family:'Google Sans',Roboto,sans-serif;">
          <div style="font-size:11px;font-weight:700;letter-spacing:1.2px;text-transform:uppercase;color:#ddd6fe;">Access Control &amp; Review Governance &bull; AgentService.GetIamPolicy + ListAgentIamProposals + Cloud Audit Logs</div>
          <div style="font-size:19px;font-weight:700;margin-top:3px;">IAM Access Matrix: Member Types, Roles (Agent Owner / User / Editor / Viewer) &amp; Pending Reviews</div>
        </div>
      row: 0
      col: 0
      width: 24
      height: 3

    - name: kpi_iam_total_bindings
      title: "Total IAM Role Bindings"
      tab_name: iam_roles_and_reviews_tab
      model: ge_agent_governance
      explore: ge_agent_and_skill_governance
      type: single_value
      fields:
        - dim_gemini_agent_permissions.permission_bindings_count
        - dim_gemini_agent_permissions.distinct_shared_principals_count
      show_single_value_title: true
      show_comparison: true
      comparison_type: value
      comparison_label: "Distinct Shared Principals"
      single_value_title: "TOTAL IAM BINDINGS"
      listen:
        resource_category_filter: view_agent_governance_summary.resource_category
        agent_type_filter: view_agent_governance_summary.agent_type
        agent_state_filter: view_agent_governance_summary.agent_state
        review_pending_state_filter: view_agent_governance_summary.review_pending_state
        author_email_filter: view_agent_governance_summary.author_email
        member_type_filter: dim_gemini_agent_permissions.member_type
        role_display_name_filter: dim_gemini_agent_permissions.role_display_name
      row: 3
      col: 0
      width: 6
      height: 4

    - name: kpi_iam_owner_bindings
      title: "Agent Owner Role Bindings"
      tab_name: iam_roles_and_reviews_tab
      model: ge_agent_governance
      explore: ge_agent_and_skill_governance
      type: single_value
      fields:
        - dim_gemini_agent_permissions.agent_owner_bindings_count
      show_single_value_title: true
      single_value_title: "AGENT OWNER BINDINGS"
      listen:
        resource_category_filter: view_agent_governance_summary.resource_category
        agent_type_filter: view_agent_governance_summary.agent_type
        agent_state_filter: view_agent_governance_summary.agent_state
        review_pending_state_filter: view_agent_governance_summary.review_pending_state
        author_email_filter: view_agent_governance_summary.author_email
        member_type_filter: dim_gemini_agent_permissions.member_type
        role_display_name_filter: dim_gemini_agent_permissions.role_display_name
      row: 3
      col: 6
      width: 6
      height: 4

    - name: kpi_iam_user_bindings
      title: "Agent User Role Bindings"
      tab_name: iam_roles_and_reviews_tab
      model: ge_agent_governance
      explore: ge_agent_and_skill_governance
      type: single_value
      fields:
        - dim_gemini_agent_permissions.agent_user_bindings_count
        - dim_gemini_agent_permissions.broad_access_bindings_count
      show_single_value_title: true
      show_comparison: true
      comparison_type: value
      comparison_label: "Domain / All-Users Grants"
      single_value_title: "AGENT USER BINDINGS"
      listen:
        resource_category_filter: view_agent_governance_summary.resource_category
        agent_type_filter: view_agent_governance_summary.agent_type
        agent_state_filter: view_agent_governance_summary.agent_state
        review_pending_state_filter: view_agent_governance_summary.review_pending_state
        author_email_filter: view_agent_governance_summary.author_email
        member_type_filter: dim_gemini_agent_permissions.member_type
        role_display_name_filter: dim_gemini_agent_permissions.role_display_name
      row: 3
      col: 12
      width: 6
      height: 4

    - name: kpi_iam_pending_proposals
      title: "Active Pending Review Proposals"
      tab_name: iam_roles_and_reviews_tab
      model: ge_agent_governance
      explore: ge_agent_and_skill_governance
      type: single_value
      fields:
        - dim_gemini_agent_iam_proposals.active_proposals_count
        - dim_gemini_agent_iam_proposals.rejected_proposals_count
      custom_color_enabled: true
      custom_color: "#d97706"
      show_single_value_title: true
      show_comparison: true
      comparison_type: value
      comparison_label: "Rejected Proposals"
      single_value_title: "ACTIVE PENDING PROPOSALS"
      listen:
        resource_category_filter: view_agent_governance_summary.resource_category
        agent_type_filter: view_agent_governance_summary.agent_type
        agent_state_filter: view_agent_governance_summary.agent_state
        review_pending_state_filter: view_agent_governance_summary.review_pending_state
        author_email_filter: view_agent_governance_summary.author_email
      row: 3
      col: 18
      width: 6
      height: 4

    - name: chart_iam_roles_by_member_type
      title: "IAM Bindings by Role (Agent Owner / User / Editor / Viewer) & Member Type"
      tab_name: iam_roles_and_reviews_tab
      model: ge_agent_governance
      explore: ge_agent_and_skill_governance
      type: looker_column
      fields:
        - dim_gemini_agent_permissions.role_display_name
        - dim_gemini_agent_permissions.member_type
        - dim_gemini_agent_permissions.permission_bindings_count
      pivots:
        - dim_gemini_agent_permissions.member_type
      filters:
        dim_gemini_agent_permissions.role_display_name: "-NULL"
      sorts:
        - dim_gemini_agent_permissions.role_display_name asc
      limit: 20
      stacking: normal
      show_view_names: false
      show_value_labels: true
      listen:
        resource_category_filter: view_agent_governance_summary.resource_category
        agent_type_filter: view_agent_governance_summary.agent_type
        agent_state_filter: view_agent_governance_summary.agent_state
        review_pending_state_filter: view_agent_governance_summary.review_pending_state
        author_email_filter: view_agent_governance_summary.author_email
        member_type_filter: dim_gemini_agent_permissions.member_type
        role_display_name_filter: dim_gemini_agent_permissions.role_display_name
      row: 7
      col: 0
      width: 13
      height: 8

    - name: chart_iam_member_type_mix
      title: "IAM Principal Distribution by Member Type"
      tab_name: iam_roles_and_reviews_tab
      model: ge_agent_governance
      explore: ge_agent_and_skill_governance
      type: looker_pie
      fields:
        - dim_gemini_agent_permissions.member_type
        - dim_gemini_agent_permissions.permission_bindings_count
      filters:
        dim_gemini_agent_permissions.member_type: "-NULL"
      sorts:
        - dim_gemini_agent_permissions.permission_bindings_count desc
      limit: 10
      value_labels: legend
      label_type: labPer
      inner_radius: 50
      listen:
        resource_category_filter: view_agent_governance_summary.resource_category
        agent_type_filter: view_agent_governance_summary.agent_type
        agent_state_filter: view_agent_governance_summary.agent_state
        review_pending_state_filter: view_agent_governance_summary.review_pending_state
        author_email_filter: view_agent_governance_summary.author_email
        member_type_filter: dim_gemini_agent_permissions.member_type
        role_display_name_filter: dim_gemini_agent_permissions.role_display_name
      row: 7
      col: 13
      width: 11
      height: 8

    - name: tbl_granular_iam_access_matrix
      title: "Granular Agent & Skill IAM Access Matrix (Member Type, Principal & Role)"
      tab_name: iam_roles_and_reviews_tab
      model: ge_agent_governance
      explore: ge_agent_and_skill_governance
      type: looker_grid
      fields:
        - view_agent_governance_summary.agent_id
        - view_agent_governance_summary.resource_category
        - view_agent_governance_summary.display_name
        - view_agent_governance_summary.author_email
        - view_agent_governance_summary.agent_state_badge
        - view_agent_governance_summary.review_pending_state_badge
        - dim_gemini_agent_permissions.member_type
        - dim_gemini_agent_permissions.member_email
        - dim_gemini_agent_permissions.role_badge
        - dim_gemini_agent_permissions.role_name
        - dim_gemini_agent_permissions.granted_time
      filters:
        dim_gemini_agent_permissions.permission_id: "-NULL"
      sorts:
        - dim_gemini_agent_permissions.granted_time desc
      limit: 200
      show_view_names: false
      show_row_numbers: true
      size_to_fit: true
      table_theme: white
      listen:
        resource_category_filter: view_agent_governance_summary.resource_category
        agent_type_filter: view_agent_governance_summary.agent_type
        agent_state_filter: view_agent_governance_summary.agent_state
        review_pending_state_filter: view_agent_governance_summary.review_pending_state
        author_email_filter: view_agent_governance_summary.author_email
        member_type_filter: dim_gemini_agent_permissions.member_type
        role_display_name_filter: dim_gemini_agent_permissions.role_display_name
      row: 15
      col: 0
      width: 24
      height: 10

    - name: tbl_iam_review_proposals_queue
      title: "IAM Sharing Review Proposals Queue (Pending / Approved / Rejected)"
      tab_name: iam_roles_and_reviews_tab
      model: ge_agent_governance
      explore: ge_agent_and_skill_governance
      type: looker_grid
      fields:
        - dim_gemini_agent_iam_proposals.proposal_id
        - view_agent_governance_summary.agent_id
        - view_agent_governance_summary.display_name
        - view_agent_governance_summary.author_email
        - dim_gemini_agent_iam_proposals.member_type
        - dim_gemini_agent_iam_proposals.member_email
        - dim_gemini_agent_iam_proposals.role_display_name
        - dim_gemini_agent_iam_proposals.proposal_state_badge
        - dim_gemini_agent_iam_proposals.created_time
        - dim_gemini_agent_iam_proposals.expire_time
        - dim_gemini_agent_iam_proposals.rejection_reason
      filters:
        dim_gemini_agent_iam_proposals.proposal_id: "-NULL"
      sorts:
        - dim_gemini_agent_iam_proposals.created_time desc
      limit: 100
      show_view_names: false
      show_row_numbers: true
      size_to_fit: true
      table_theme: white
      listen:
        resource_category_filter: view_agent_governance_summary.resource_category
        agent_type_filter: view_agent_governance_summary.agent_type
        agent_state_filter: view_agent_governance_summary.agent_state
        review_pending_state_filter: view_agent_governance_summary.review_pending_state
        author_email_filter: view_agent_governance_summary.author_email
      row: 25
      col: 0
      width: 24
      height: 9

    # =========================================================================
    # TAB 3: SKILLS GOVERNANCE & INVOCATIONS (Starts at row 0)
    # =========================================================================
    - name: header_ge_04_skills
      type: text
      tab_name: skills_governance_tab
      title_text: ""
      subtitle_text: ""
      body_text: |
        <div style="background:linear-gradient(135deg,#0f172a 0%,#0f766e 100%);color:#ffffff;padding:16px 22px;border-radius:10px;border-left:5px solid #14b8a6;font-family:'Google Sans',Roboto,sans-serif;">
          <div style="font-size:11px;font-weight:700;letter-spacing:1.2px;text-transform:uppercase;color:#99f6e4;">Skills Telemetry &bull; SKILL_AGENT + SkillRegistryService + ObservabilityLog.skill_activity_info</div>
          <div style="font-size:19px;font-weight:700;margin-top:3px;">Skills Catalog, Selection Funnel &amp; Adoption Metrics</div>
        </div>
      row: 0
      col: 0
      width: 24
      height: 3

    - name: kpi_skills_catalog_total
      title: "Total Cataloged Skills"
      tab_name: skills_governance_tab
      model: ge_agent_governance
      explore: ge_agent_and_skill_governance
      type: single_value
      fields:
        - view_agent_governance_summary.total_skills_count
        - view_agent_governance_summary.active_creators_count
      filters:
        view_agent_governance_summary.resource_category: "SKILL"
      show_single_value_title: true
      show_comparison: true
      comparison_type: value
      comparison_label: "Distinct Skill Authors"
      single_value_title: "TOTAL CATALOGED SKILLS"
      listen:
        agent_state_filter: view_agent_governance_summary.agent_state
        review_pending_state_filter: view_agent_governance_summary.review_pending_state
        author_email_filter: view_agent_governance_summary.author_email
      row: 3
      col: 0
      width: 6
      height: 4

    - name: kpi_skills_invocations
      title: "Total Skill Invocations & Selections"
      tab_name: skills_governance_tab
      model: ge_agent_governance
      explore: ge_skill_invocations
      type: single_value
      fields:
        - fct_skill_invocations.skill_invocations_count
        - fct_skill_invocations.distinct_skills_invoked_count
      show_single_value_title: true
      show_comparison: true
      comparison_type: value
      comparison_label: "Distinct Skills Used"
      single_value_title: "SKILL INVOCATIONS / SELECTIONS"
      listen:
        agent_state_filter: dim_gemini_agent_catalog.agent_state
        review_pending_state_filter: dim_gemini_agent_catalog.review_pending_state
        author_email_filter: dim_gemini_agent_catalog.author_email
      row: 3
      col: 6
      width: 6
      height: 4

    - name: kpi_skills_distinct_users
      title: "Distinct Skill Users"
      tab_name: skills_governance_tab
      model: ge_agent_governance
      explore: ge_skill_invocations
      type: single_value
      fields:
        - fct_skill_invocations.distinct_skill_users_count
        - fct_skill_invocations.avg_candidate_skills_offered
      show_single_value_title: true
      show_comparison: true
      comparison_type: value
      comparison_label: "Avg Candidate Skills Offered"
      single_value_title: "DISTINCT SKILL USERS"
      listen:
        agent_state_filter: dim_gemini_agent_catalog.agent_state
        review_pending_state_filter: dim_gemini_agent_catalog.review_pending_state
        author_email_filter: dim_gemini_agent_catalog.author_email
      row: 3
      col: 12
      width: 6
      height: 4

    - name: kpi_skills_pending_review
      title: "Skills Pending Review"
      tab_name: skills_governance_tab
      model: ge_agent_governance
      explore: ge_agent_and_skill_governance
      type: single_value
      fields:
        - view_agent_governance_summary.pending_governance_review_count
      filters:
        view_agent_governance_summary.resource_category: "SKILL"
      custom_color_enabled: true
      custom_color: "#dc2626"
      show_single_value_title: true
      single_value_title: "SKILLS PENDING REVIEW"
      listen:
        agent_state_filter: view_agent_governance_summary.agent_state
        author_email_filter: view_agent_governance_summary.author_email
      row: 3
      col: 18
      width: 6
      height: 4

    - name: chart_daily_skill_invocations
      title: "Daily Skill Invocations & Selections by Telemetry Source"
      tab_name: skills_governance_tab
      model: ge_agent_governance
      explore: ge_skill_invocations
      type: looker_area
      fields:
        - fct_skill_invocations.event_date
        - fct_skill_invocations.telemetry_source
        - fct_skill_invocations.skill_invocations_count
      pivots:
        - fct_skill_invocations.telemetry_source
      sorts:
        - fct_skill_invocations.event_date asc
      limit: 500
      stacking: normal
      show_view_names: false
      listen:
        agent_state_filter: dim_gemini_agent_catalog.agent_state
        review_pending_state_filter: dim_gemini_agent_catalog.review_pending_state
        author_email_filter: dim_gemini_agent_catalog.author_email
      row: 7
      col: 0
      width: 12
      height: 8

    - name: chart_top_skills_used
      title: "Top 10 Most Used Skills (Invocations & Distinct Users)"
      tab_name: skills_governance_tab
      model: ge_agent_governance
      explore: ge_skill_invocations
      type: looker_bar
      fields:
        - fct_skill_invocations.skill_display_name
        - fct_skill_invocations.skill_invocations_count
        - fct_skill_invocations.distinct_skill_users_count
      filters:
        fct_skill_invocations.skill_display_name: "-NULL"
      sorts:
        - fct_skill_invocations.skill_invocations_count desc
      limit: 10
      show_view_names: false
      show_value_labels: true
      listen:
        agent_state_filter: dim_gemini_agent_catalog.agent_state
        review_pending_state_filter: dim_gemini_agent_catalog.review_pending_state
        author_email_filter: dim_gemini_agent_catalog.author_email
      row: 7
      col: 12
      width: 12
      height: 8

    - name: tbl_skills_inventory_grid
      title: "Skills Catalog & Governance Grid (All Applicable Metadata, IAM & Invocation Fields)"
      tab_name: skills_governance_tab
      model: ge_agent_governance
      explore: ge_agent_and_skill_governance
      type: looker_grid
      fields:
        - view_agent_governance_summary.agent_id
        - view_agent_governance_summary.display_name
        - view_agent_governance_summary.description
        - view_agent_governance_summary.agent_type
        - view_agent_governance_summary.agent_state_badge
        - view_agent_governance_summary.created_cal_date
        - view_agent_governance_summary.last_updated_cal_date
        - view_agent_governance_summary.review_pending_state_badge
        - view_agent_governance_summary.author_email
        - view_agent_governance_summary.member_types_list
        - view_agent_governance_summary.roles_summary
        - view_agent_governance_summary.total_invocations_sum
        - view_agent_governance_summary.last_invoked_ts_time
      filters:
        view_agent_governance_summary.resource_category: "SKILL"
      sorts:
        - view_agent_governance_summary.total_invocations_sum desc
      limit: 200
      show_view_names: false
      show_row_numbers: true
      truncate_text: false
      size_to_fit: true
      table_theme: white
      listen:
        agent_state_filter: view_agent_governance_summary.agent_state
        review_pending_state_filter: view_agent_governance_summary.review_pending_state
        author_email_filter: view_agent_governance_summary.author_email
        member_type_filter: dim_gemini_agent_permissions.member_type
        role_display_name_filter: dim_gemini_agent_permissions.role_display_name
      row: 15
      col: 0
      width: 24
      height: 10
