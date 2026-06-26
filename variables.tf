variable "organization" {
  description = "HCP Terraform organization name."
  type        = string
  default     = "mkdatz"
}

variable "project_name" {
  description = "Existing HCP Terraform project to manage access for."
  type        = string
  default     = "S3 Examples"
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
