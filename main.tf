locals {
  organization          = var.organization
  management_project_id = try(data.tfe_outputs.s3_hcp_management.values.project_id, null)
  s3_project_id         = var.project_id != null && trimspace(var.project_id) != "" ? var.project_id : local.management_project_id
}

provider "tfe" {}

data "tfe_organization" "org" {
  name = local.organization
}

data "tfe_outputs" "s3_hcp_management" {
  organization = local.organization
  workspace    = var.hcp_management_workspace
}
