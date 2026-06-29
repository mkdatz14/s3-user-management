locals {
  organization = var.organization
}

provider "tfe" {
  token = var.tfe_token
}

data "tfe_organization" "org" {
  name = local.organization
}
