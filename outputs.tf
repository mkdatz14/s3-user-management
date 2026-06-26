output "project_id" {
  description = "S3 Examples project ID."
  value       = local.s3_project_id
}

output "team_names" {
  description = "Managed team names."
  value       = [for team in tfe_team.managed_teams : team.name]
}
