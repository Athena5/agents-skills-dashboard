# =============================================================================
# LookML Data Tests: Primary Key & Production Data Integrity Assertions
# Run via Looker Validator / Run Data Tests after connecting BigQuery.
#
# Each test compares total row count against COUNT(DISTINCT primary_key) with no
# dimension grouping so the query always returns exactly 1 row (0 = 0 passes on
# empty Day-0 tables, while any duplicate or NULL primary key fails immediately).
# =============================================================================

test: agent_governance_summary_pk_is_unique {
  explore_source: ge_agent_and_skill_governance {
    column: row_count { field: view_agent_governance_summary.total_resources_count }
    column: distinct_pk_count { field: view_agent_governance_summary.distinct_agent_ids_count }
  }
  assert: every_agent_id_is_unique {
    expression: ${view_agent_governance_summary.total_resources_count} = ${view_agent_governance_summary.distinct_agent_ids_count} ;;
  }
}

test: agent_permissions_pk_is_unique {
  explore_source: ge_agent_and_skill_governance {
    column: binding_count { field: dim_gemini_agent_permissions.permission_bindings_count }
    column: distinct_pk_count { field: dim_gemini_agent_permissions.distinct_permission_ids_count }
    filters: [dim_gemini_agent_permissions.permission_id: "-NULL"]
  }
  assert: every_permission_id_is_unique {
    expression: ${dim_gemini_agent_permissions.permission_bindings_count} = ${dim_gemini_agent_permissions.distinct_permission_ids_count} ;;
  }
}

test: bq_slot_finops_jobs_pk_is_unique {
  explore_source: ge_bigquery_slot_finops {
    column: job_count { field: fct_ge_bq_slot_cost_attribution.labeled_jobs_count }
    column: distinct_pk_count { field: fct_ge_bq_slot_cost_attribution.distinct_job_ids_count }
  }
  assert: every_job_id_is_unique {
    expression: ${fct_ge_bq_slot_cost_attribution.labeled_jobs_count} = ${fct_ge_bq_slot_cost_attribution.distinct_job_ids_count} ;;
  }
}

test: usage_audit_interactions_pk_is_unique {
  explore_source: ge_usage_audit_interactions {
    column: event_count { field: view_usage_audit_interactions.interactions_count }
    column: distinct_pk_count { field: view_usage_audit_interactions.distinct_event_ids_count }
  }
  assert: every_event_id_is_unique {
    expression: ${view_usage_audit_interactions.interactions_count} = ${view_usage_audit_interactions.distinct_event_ids_count} ;;
  }
}
