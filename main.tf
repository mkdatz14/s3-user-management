locals {
  organization = var.organization
}

provider "tfe" {}

data "tfe_organization" "org" {
  name = local.organization
}

data "tfe_outputs" "s3_hcp_management" {
  organization = local.organization
  workspace    = var.hcp_management_workspace
}
