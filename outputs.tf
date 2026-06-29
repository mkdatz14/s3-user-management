output "project_id" {
  description = "S3 Examples project ID."
  value       = var.project_id
}

output "team_names" {
  description = "Managed team names."
  value       = [for team in tfe_team.managed_teams : team.name]
}

output "team_project_access" {
  description = "Project access grants created for each managed team."
  value = {
    for team_name, access in tfe_team_project_access.managed_access :
    team_name => {
      access_id  = access.id
      access     = access.access
      project_id = access.project_id
      team_id    = access.team_id
    }
  }
}
