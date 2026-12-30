include: "/views/raw/dim_gemini_agent_catalog.view.lkml"

# =============================================================================
# Refined View: +dim_gemini_agent_catalog
# =============================================================================

view: +dim_gemini_agent_catalog {
  # --- 1. Keys ---
  dimension: agent_id {
    group_label: "01 Identity"
    label: "Agent / Skill ID"
    description: "Unique Discovery Engine Agent or Skill ID."
  }

  # --- 2. Dimensions ---
  dimension: resource_category {
    group_label: "01 Identity"
    label: "Resource Category"
  }

  dimension: display_name {
    group_label: "01 Identity"
    label: "Display Name"
  }

  dimension: description {
    group_label: "01 Identity"
    label: "Description"
  }

  dimension: agent_type {
    group_label: "02 Lifecycle & Governance"
    label: "Agent / Skill Type"
  }

  dimension: agent_state {
    group_label: "02 Lifecycle & Governance"
    label: "Agent State"
  }

  dimension: review_pending_state {
    group_label: "02 Lifecycle & Governance"
    label: "Review Pending State"
  }

  dimension: sharing_config_scope {
    group_label: "02 Lifecycle & Governance"
    label: "Sharing Scope"
  }

  dimension: author_email {
    group_label: "03 Ownership"
    label: "Author Email"
  }

  dimension: author_domain {
    group_label: "03 Ownership"
    label: "Author Domain"
  }

  # --- 3. Measures ---
  measure: catalog_resources_count {
    type: count
    label: "Catalog Resources Count"
    value_format_name: decimal_0
    drill_fields: []
    link: {
      label: "Inspect Catalog Resources (Grid)"
      url: "@{VIZ_GRID_TABLE}{{ link }}&fields=dim_gemini_agent_catalog.agent_id,dim_gemini_agent_catalog.resource_category,dim_gemini_agent_catalog.display_name,dim_gemini_agent_catalog.agent_type,dim_gemini_agent_catalog.agent_state,dim_gemini_agent_catalog.review_pending_state,dim_gemini_agent_catalog.author_email&limit=100&vis_config={{ vis_config | encode_uri }}&toggle=dat,pik,vis"
    }
  }

  measure: distinct_authors_count {
    type: count_distinct
    label: "Distinct Authors"
    sql: ${author_email} ;;
    value_format_name: decimal_0
  }
}
