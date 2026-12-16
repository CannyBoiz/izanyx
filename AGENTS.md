## Agent skills

### Issue tracker

Issues live in GitHub Issues for CannyBoiz/cannyboiz-devops-hub (gh CLI). See `docs/agents/issue-tracker.md`.

### Triage labels

Default vocabulary: `needs-triage`, `needs-info`, `ready-for-agent`, `ready-for-human`, `wontfix`. See `docs/agents/triage-labels.md`.

### Domain docs

Single-context: one `GLOSSARY.md` and `docs/adr/` at the repo root. See `docs/agents/domain.md`.

## Terraform upgrade freeze (HCSEC-2026-64)

Since 2026-12-05 HashiCorp has been handling a breach of HCP Terraform and a theft of secrets from its CI, including terraform-provider-aws's ([bulletin](https://discuss.hashicorp.com/t/hcsec-2026-64-security-update-regarding-hashicorp-ci-systems-updated-december-9-2026/78844)). It found no tampered releases but advises holding upgrades. This repo keeps state locally and never used HCP Terraform, so the breach itself doesn't touch it and no credentials need rotating.

Until the bulletin says new releases are safe:

- Run the Terraform CLI that `required_version` pins in each `provider.tf`, and the provider versions in each `.terraform.lock.hcl`; install with `terraform init -lockfile=readonly`.
- Pin any new provider to an exact version published before 2026-12-05.
- Ask the user before upgrading Terraform or a provider, or changing `required_version` or a `.terraform.lock.hcl`.

When the bulletin gives the all-clear: `sudo apt-mark unhold terraform` (the user installs Terraform from apt and holds it there), upgrade Terraform and the providers, relax `required_version`, commit the new lock files and delete this section.
