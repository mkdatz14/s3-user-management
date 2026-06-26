resource "tfe_team_project_access" "managed_access" {
  for_each = local.terraform_managed_teams

  team_id    = tfe_team.managed_teams[each.key].id
  project_id = local.s3_project_id
  access     = each.value.access_level

  lifecycle {
    precondition {
      condition     = local.s3_project_id != null && trimspace(local.s3_project_id) != ""
      error_message = "Set project_id directly or apply the s3-hcp-management workspace so its project_id output is available."
    }
  }
}
