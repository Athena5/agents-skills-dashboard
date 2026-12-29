project_name: "ge_agent_governance"

# =============================================================================
# Parameterized Connection & BigQuery Location Constants
# Override these values in Looker Project Settings or manifest import when
# deploying to a production environment.
# =============================================================================

constant: CONNECTION_NAME {
  value: "bigquery_ge_governance"
  export: override_optional
}

constant: GCP_PROJECT_ID {
  value: "white-glove-gantry-test"
  export: override_optional
}

constant: BQ_DATASET_ID {
  value: "gemini_enterprise_governance"
  export: override_optional
}

# =============================================================================
# Centralized Visual Drill Constants (Expanded Share URL Pattern)
# =============================================================================

constant: VIZ_LINE_CHART {
  value: "{% assign vis_config = '{\"type\":\"looker_line\",\"x_axis_gridlines\":false,\"y_axis_gridlines\":true,\"show_view_names\":false,\"show_y_axis_labels\":true,\"show_y_axis_ticks\":true,\"legend_position\":\"center\",\"interpolation\":\"monotone\"}' %}"
}

constant: VIZ_COLUMN_CHART {
  value: "{% assign vis_config = '{\"type\":\"looker_column\",\"x_axis_gridlines\":false,\"y_axis_gridlines\":true,\"show_view_names\":false,\"show_y_axis_labels\":true,\"show_y_axis_ticks\":true,\"show_value_labels\":true,\"stacking\":\"\"}' %}"
}

constant: VIZ_PIE_CHART {
  value: "{% assign vis_config = '{\"type\":\"looker_pie\",\"value_labels\":\"legend\",\"label_type\":\"labPer\",\"inner_radius\":50}' %}"
}

constant: VIZ_GRID_TABLE {
  value: "{% assign vis_config = '{\"type\":\"looker_grid\",\"show_view_names\":false,\"show_row_numbers\":true,\"size_to_fit\":true,\"table_theme\":\"white\",\"truncate_text\":false}' %}"
}
