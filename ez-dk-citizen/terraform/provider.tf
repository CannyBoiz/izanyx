terraform {
  required_version = "1.17.1" # frozen for HCSEC-2026-64, see AGENTS.md

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
  }
}

provider "aws" {
  region = "eu-north-1"
}
