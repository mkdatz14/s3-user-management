resource "tfe_team_project_access" "managed_access" {
  for_each = local.terraform_managed_teams

  team_id    = tfe_team.managed_teams[each.key].id
  project_id = data.tfe_outputs.s3_hcp_management.values.project_id
  access     = each.value.access_level
}
