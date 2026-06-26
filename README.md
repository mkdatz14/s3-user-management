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
- HCP Terraform user or team token with permissions to manage teams, organization memberships, and project access.
- The `S3 Examples` project and `s3-user-management` HCP Terraform workspace must already exist. They are created by `s3-hcp-management`, which also sets the `project_id` Terraform variable for this workspace.

Export your token before running locally:

```sh
export TFE_TOKEN="<your-hcp-terraform-token>"
```

## Configuration

Create `terraform.tfvars` from the example:

```sh
cp terraform.tfvars.example terraform.tfvars
```

Set the member email lists:

```hcl
team_members = {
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

## Usage

```sh
terraform init
terraform plan
terraform apply
```

## Variables

| Variable | Default | Purpose |
| --- | --- | --- |
| `organization` | `mkdatz` | HCP Terraform organization name. |
| `project_id` | Set by `s3-hcp-management` | Existing S3 project ID created by `s3-hcp-management`. |
| `team_members` | `{}` | Email lists for developers, operators, and viewers. |
