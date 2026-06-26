output "project_id" {
  description = "S3 Examples project ID."
  value       = data.tfe_outputs.s3_hcp_management.values.project_id
}

output "team_names" {
  description = "Managed team names."
  value       = [for team in tfe_team.managed_teams : team.name]
}
