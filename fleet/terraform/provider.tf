# The read-write HCLOUD_TOKEN comes from the secrets repo and never touches disk:
#   just fleet terraform plan
terraform {
  required_version = "1.17.1" # frozen for HCSEC-2026-64, see AGENTS.md

  required_providers {
    hcloud = {
      source  = "hetznercloud/hcloud"
      version = "~> 1.45"
    }
  }
}

provider "hcloud" {}
