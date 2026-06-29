variable "organization" {
  description = "HCP Terraform organization name."
  type        = string
  default     = "mkdatz"
}

variable "tfe_token" {
  description = "HCP Terraform token for a user or team with permission to manage teams, memberships, and project access in the organization."
  type        = string
  sensitive   = true
  nullable    = false
}

variable "project_id" {
  description = "Existing S3 Examples project ID created by s3-hcp-management."
  type        = string
}

variable "team_members" {
  description = "Team members to invite and assign, keyed by team name."
  type = object({
    developers = optional(list(string), [])
    operators  = optional(list(string), [])
    viewers    = optional(list(string), [])
  })
  default = {}
}
