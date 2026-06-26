resource "tfe_team_project_access" "managed_access" {
  for_each = local.terraform_managed_teams

  team_id    = tfe_team.managed_teams[each.key].id
  project_id = var.project_id
  access     = each.value.access_level
}
