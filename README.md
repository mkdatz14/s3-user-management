# s3-user-management

Terraform configuration to manage HCP Terraform teams, user memberships, and project access for the S3 demos.

## What This Repo Manages

- Creates S3 demo teams in an HCP Terraform organization.
- Creates organization memberships for users by email.
- Adds organization members to the managed teams.
- Grants team-level access to the existing `S3 Examples` project.

This repo does not create the `S3 Examples` project, S3 workload workspaces, or its own `s3-user-management` HCP Terraform workspace. Those shared HCP Terraform resources are created by `s3-hcp-management`; this repo only manages users, teams, and access against them.

## Managed Teams

| Team | Project access | Intended use |
| --- | --- | --- |
| `s3-developers` | `write` | Queue runs, update workspace variables, and collaborate on dev workflows. |
| `s3-operators` | `maintain` | Operate S3 demo workspaces and manage day-to-day workspace settings. |
| `s3-viewers` | `read` | View project, workspace, and run details. |

## Prerequisites

- Terraform 1.15.5+
- HCP Terraform user or team token with permissions to manage teams, organization memberships, and project access. The token must belong to an organization owner or to a team with `manage_teams`, `manage_membership`, and project-management permissions in the target organization.
- The `S3 Examples` project and `s3-user-management` HCP Terraform workspace must already exist. They are created by `s3-hcp-management`, which also sets the `project_id` Terraform variable for this workspace.

Set `tfe_token` as a sensitive Terraform variable in the `s3-user-management` HCP Terraform workspace under **Variables > Terraform variables**.

## Configuration

Configure this repo through Terraform variables in the HCP Terraform workspace. The `project_id` variable is managed by `s3-hcp-management`; add `tfe_token` manually as sensitive, and set `team_members` as an HCL Terraform variable when assigning users.

Example `team_members` workspace variable value:

```hcl
{
  developers = [
    "developer@example.com"
  ]
  operators = [
    "operator@example.com"
  ]
  viewers = [
    "viewer@example.com"
  ]
}
```

Keep a list empty if you want to create the team without inviting members yet.

## HCP Terraform Run

This repository is intended to run through the VCS-connected `s3-user-management` HCP Terraform workspace. Commit changes to the connected branch, then review and apply the run in HCP Terraform.

After apply, confirm the differentiated project access grants in the workspace run or state outputs. The `team_project_access` output is keyed by team name and includes the HCP Terraform project access ID plus the built-in access role assigned to that team:

| Team | Expected access |
| --- | --- |
| `s3-developers` | `write` |
| `s3-operators` | `maintain` |
| `s3-viewers` | `read` |

## Variables

| Variable | Default | Purpose |
| --- | --- | --- |
| `organization` | `mkdatz` | HCP Terraform organization name. |
| `tfe_token` | Required | Sensitive HCP Terraform token with permission to manage teams, memberships, and project access. |
| `project_id` | Set by `s3-hcp-management` | Existing S3 project ID created by `s3-hcp-management`. |
| `team_members` | `{}` | Email lists for developers, operators, and viewers. |
