output "project_id" {
  description = "S3 Examples project ID."
  value       = data.tfe_project.s3.id
}

output "team_names" {
  description = "Managed team names."
  value       = [for team in tfe_team.managed_teams : team.name]
}
