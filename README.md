# GCP Infrastructure Modules (Terraform)

Production-ready, modular Terraform for GCP. Provisions GKE, VPC, Cloud SQL, IAM, monitoring.

## Modules
- `modules/gke` — GKE cluster with node pools, autoscaling, workload identity
- `modules/vpc` — VPC, subnets, firewall rules, Cloud NAT
- `modules/cloud-sql` — PostgreSQL with HA, backups, private networking
- `modules/iam` — Service accounts, bindings, least-privilege policies
- `modules/monitoring` — Dashboards, alert policies, uptime checks

## Usage
```bash
cd environments/dev
terraform init
terraform plan -var-file="dev.tfvars"
terraform apply -var-file="dev.tfvars"
```
