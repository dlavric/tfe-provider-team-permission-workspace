terraform {
  cloud {
    hostname     = "podman1.daniela.sbx.hashidemos.io"
    organization = "daniela-org"

    workspaces {
      name = "team-read-workspace"
    }
  }
}

terraform {
  required_providers {
    tfe = {
      source  = "hashicorp/tfe"
      version = "0.70.0"
    }
  }
}

provider "tfe" {
  token    = var.token
  hostname = var.hostname
}

resource "tfe_team" "test" {
  name         = "team-read-2"
  organization = "daniela-org"
}

resource "tfe_workspace" "test" {
  name         = "team-read-workspace-2"
  organization = tfe_team.test.organization
}

resource "tfe_team_access" "test" {
  permissions {
    runs              = "read"
    variables         = "none"
    state_versions    = "none"
    sentinel_mocks    = "none"
    workspace_locking = true
    run_tasks         = false
  }
  team_id      = tfe_team.test.id
  workspace_id = tfe_workspace.test.id
}