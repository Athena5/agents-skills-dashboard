# =============================================================================
# LookML Data Tests: Primary Key & Production Data Integrity Assertions
# Run via Looker Validator / Run LookML Tests after connecting BigQuery.
# =============================================================================

test: agent_governance_summary_pk_is_unique {
  explore_source: ge_agent_and_skill_governance {
    column: agent_id { field: view_agent_governance_summary.agent_id }
    column: row_count { field: view_agent_governance_summary.total_resources_count }
    sorts: [view_agent_governance_summary.total_resources_count: desc]
    limit: 1
  }
  assert: max_rows_per_agent_id_is_one {
    expression: ${view_agent_governance_summary.total_resources_count} <= 1 ;;
  }
}

test: agent_permissions_pk_is_unique {
  explore_source: ge_agent_and_skill_governance {
    column: permission_id { field: dim_gemini_agent_permissions.permission_id }
    column: binding_count { field: dim_gemini_agent_permissions.permission_bindings_count }
    filters: [dim_gemini_agent_permissions.permission_id: "-NULL"]
    sorts: [dim_gemini_agent_permissions.permission_bindings_count: desc]
    limit: 1
  }
  assert: max_rows_per_permission_id_is_one {
    expression: ${dim_gemini_agent_permissions.permission_bindings_count} <= 1 ;;
  }
}

test: bq_slot_finops_jobs_pk_is_unique {
  explore_source: ge_bigquery_slot_finops {
    column: job_id { field: fct_ge_bq_slot_cost_attribution.job_id }
    column: job_count { field: fct_ge_bq_slot_cost_attribution.labeled_jobs_count }
    sorts: [fct_ge_bq_slot_cost_attribution.labeled_jobs_count: desc]
    limit: 1
  }
  assert: max_rows_per_job_id_is_one {
    expression: ${fct_ge_bq_slot_cost_attribution.labeled_jobs_count} <= 1 ;;
  }
}

test: usage_audit_interactions_pk_is_unique {
  explore_source: ge_usage_audit_interactions {
    column: event_id { field: view_usage_audit_interactions.event_id }
    column: event_count { field: view_usage_audit_interactions.interactions_count }
    sorts: [view_usage_audit_interactions.interactions_count: desc]
    limit: 1
  }
  assert: max_rows_per_event_id_is_one {
    expression: ${view_usage_audit_interactions.interactions_count} <= 1 ;;
  }
}
