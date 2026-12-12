output "container_groups" {
  description = "Map (same keys as var.container_groups) of every output from each container instance groups created -- see upstream module docs for the full shape."
  value       = module.container_group
}

output "names" {
  description = "Name of every resource created by this module call, per input map and key: the generated org-standard name, or with name_override = true the entry's own name."
  value = {
    container_groups = local.container_groups_names
  }

  precondition {
    condition     = length(distinct(values(local.container_groups_names))) == length(local.container_groups_names)
    error_message = "Several entries of var.container_groups resolve to the same name. Give them distinct `instance` (or `workload`) values, or set name_override = true and name them yourself."
  }

  precondition {
    condition     = length(local.name_override_errors) == 0
    error_message = var.name_override ? "name_override = true takes every name as given, but these entries have none: ${join(", ", local.name_override_errors)}." : "name_override = false generates every name with terraform-azure-naming, but these entries set one: ${join(", ", local.name_override_errors)}. Remove it, or set name_override = true to use your own names."
  }
}
