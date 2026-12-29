# =============================================================================
# Raw View: view_agent_governance_summary
# 1:1 physical mapping to production/sql/04_view_agent_governance_summary.sql
# =============================================================================

view: view_agent_governance_summary {
  sql_table_name: `@{GCP_PROJECT_ID}.@{BQ_DATASET_ID}.view_agent_governance_summary` ;;

  dimension: agent_id {
    primary_key: yes
    type: string
    sql: ${TABLE}.agent_id ;;
  }

  dimension: agent_id_with_name {
    type: string
    sql: ${TABLE}.agent_id_with_name ;;
  }

  dimension: agent_invocations {
    type: number
    sql: ${TABLE}.agent_invocations ;;
  }

  dimension: agent_origin {
    type: string
    sql: ${TABLE}.agent_origin ;;
  }

  dimension: agent_sharing_state {
    type: string
    sql: ${TABLE}.agent_sharing_state ;;
  }

  dimension: agent_state {
    type: string
    sql: ${TABLE}.agent_state ;;
  }

  dimension: agent_type {
    type: string
    sql: ${TABLE}.agent_type ;;
  }

  dimension: approved_iam_proposals_count {
    type: number
    sql: ${TABLE}.approved_iam_proposals_count ;;
  }

  dimension: author_domain {
    type: string
    sql: ${TABLE}.author_domain ;;
  }

  dimension: author_email {
    type: string
    sql: ${TABLE}.author_email ;;
  }

  dimension: catalog_source {
    type: string
    sql: ${TABLE}.catalog_source ;;
  }

  dimension_group: created_cal {
    type: time
    timeframes: [date, week, month, year]
    datatype: date
    sql: ${TABLE}.created_date ;;
  }

  dimension_group: created_ts {
    type: time
    timeframes: [raw, time, date, week, month, year]
    sql: ${TABLE}.created_time ;;
  }

  dimension: days_since_last_invocation {
    type: number
    sql: ${TABLE}.days_since_last_invocation ;;
  }

  dimension: description {
    type: string
    sql: ${TABLE}.description ;;
  }

  dimension: display_name {
    type: string
    sql: ${TABLE}.display_name ;;
  }

  dimension: distinct_active_users {
    type: number
    sql: ${TABLE}.distinct_active_users ;;
  }

  dimension: active_users_last_30d {
    type: number
    sql: ${TABLE}.active_users_last_30d ;;
  }

  dimension: monthly_chat_sessions {
    type: number
    sql: ${TABLE}.monthly_chat_sessions ;;
  }

  dimension: editor_role_count {
    type: number
    sql: ${TABLE}.editor_role_count ;;
  }

  dimension: engine_id {
    type: string
    sql: ${TABLE}.engine_id ;;
  }

  dimension: execution_success_rate {
    type: number
    sql: ${TABLE}.execution_success_rate ;;
  }

  dimension: failed_invocations {
    type: number
    sql: ${TABLE}.failed_invocations ;;
  }

  dimension: has_active_iam_proposals {
    type: yesno
    sql: ${TABLE}.has_active_iam_proposals ;;
  }

  dimension: has_oversharing_risk {
    type: yesno
    sql: ${TABLE}.has_oversharing_risk ;;
  }

  dimension: invocations_last_30d {
    type: number
    sql: ${TABLE}.invocations_last_30d ;;
  }

  dimension: is_active_last_30d {
    type: yesno
    sql: ${TABLE}.is_active_last_30d ;;
  }

  dimension: is_shelfware_risk {
    type: yesno
    sql: ${TABLE}.is_shelfware_risk ;;
  }

  dimension: is_stale_60d {
    type: yesno
    sql: ${TABLE}.is_stale_60d ;;
  }

  dimension: is_unused_orphan {
    type: yesno
    sql: ${TABLE}.is_unused_orphan ;;
  }

  dimension_group: last_invoked_cal {
    type: time
    timeframes: [date, week, month]
    datatype: date
    sql: ${TABLE}.last_invoked_date ;;
  }

  dimension_group: last_invoked_ts {
    type: time
    timeframes: [raw, time, date, week, month]
    sql: ${TABLE}.last_invoked_at ;;
  }

  dimension_group: last_updated_cal {
    type: time
    timeframes: [date, week, month, year]
    datatype: date
    sql: ${TABLE}.last_updated_date ;;
  }

  dimension_group: last_updated_ts {
    type: time
    timeframes: [raw, time, date, week, month, year]
    sql: ${TABLE}.last_updated_time ;;
  }

  dimension: member_types_list {
    type: string
    sql: ${TABLE}.member_types_list ;;
  }

  dimension: observability_enabled {
    type: yesno
    sql: ${TABLE}.observability_enabled ;;
  }

  dimension: owner_display_name {
    type: string
    sql: ${TABLE}.owner_display_name ;;
  }

  dimension: owner_role_count {
    type: number
    sql: ${TABLE}.owner_role_count ;;
  }

  dimension: peer_invocations {
    type: number
    sql: ${TABLE}.peer_invocations ;;
  }

  dimension: pending_iam_proposals_count {
    type: number
    sql: ${TABLE}.pending_iam_proposals_count ;;
  }

  dimension: rejected_iam_proposals_count {
    type: number
    sql: ${TABLE}.rejected_iam_proposals_count ;;
  }

  dimension: resource_category {
    type: string
    sql: ${TABLE}.resource_category ;;
  }

  dimension: review_pending_state {
    type: string
    sql: ${TABLE}.review_pending_state ;;
  }

  dimension: roles_summary {
    type: string
    sql: ${TABLE}.roles_summary ;;
  }

  dimension: self_invocations {
    type: number
    sql: ${TABLE}.self_invocations ;;
  }

  dimension: sensitive_logging_enabled {
    type: yesno
    sql: ${TABLE}.sensitive_logging_enabled ;;
  }

  dimension: shared_domains_count {
    type: number
    sql: ${TABLE}.shared_domains_count ;;
  }

  dimension: shared_groups_count {
    type: number
    sql: ${TABLE}.shared_groups_count ;;
  }

  dimension: shared_service_accounts_count {
    type: number
    sql: ${TABLE}.shared_service_accounts_count ;;
  }

  dimension: shared_users_count {
    type: number
    sql: ${TABLE}.shared_users_count ;;
  }

  dimension: shared_workforce_pools_count {
    type: number
    sql: ${TABLE}.shared_workforce_pools_count ;;
  }

  dimension: sharing_config_scope {
    type: string
    sql: ${TABLE}.sharing_config_scope ;;
  }

  dimension: sharing_distribution_bucket {
    type: string
    sql: ${TABLE}.sharing_distribution_bucket ;;
  }

  dimension: succeeded_invocations {
    type: number
    sql: ${TABLE}.succeeded_invocations ;;
  }

  dimension: total_input_tokens {
    type: number
    sql: ${TABLE}.total_input_tokens ;;
  }

  dimension: total_output_tokens {
    type: number
    sql: ${TABLE}.total_output_tokens ;;
  }

  dimension: total_reasoning_tokens {
    type: number
    sql: ${TABLE}.total_reasoning_tokens ;;
  }

  dimension: total_shared_members {
    type: number
    sql: ${TABLE}.total_shared_members ;;
  }

  dimension: user_principal_logging_enabled {
    type: yesno
    sql: ${TABLE}.user_principal_logging_enabled ;;
  }

  dimension: user_role_count {
    type: number
    sql: ${TABLE}.user_role_count ;;
  }

  dimension: viewer_role_count {
    type: number
    sql: ${TABLE}.viewer_role_count ;;
  }
}
