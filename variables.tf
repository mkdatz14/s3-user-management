variable "organization" {
  description = "HCP Terraform organization name."
  type        = string
  default     = "mkdatz"
}

variable "hcp_management_workspace" {
  description = "HCP Terraform workspace that creates the S3 Examples project and exposes its project_id output."
  type        = string
  default     = "s3-hcp-management"
}

variable "project_id" {
  description = "Existing S3 Examples project ID. When unset, this is read from the hcp_management_workspace outputs."
  type        = string
  default     = null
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
