locals {
  organization = var.organization
}

provider "tfe" {}

data "tfe_organization" "org" {
  name = local.organization
}

data "tfe_project" "s3" {
  name         = var.project_name
  organization = local.organization
}
