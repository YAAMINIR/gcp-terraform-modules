terraform {
  required_version = ">= 1.5"
  backend "gcs" { bucket = "tf-state-yaamini"; prefix = "dev" }
}
provider "google" { project = var.project_id; region = var.region }
variable "project_id" {}
variable "region" { default = "europe-west4" }

module "vpc" {
  source       = "../../modules/vpc"
  project_id   = var.project_id
  region       = var.region
  network_name = "dev-network"
}

module "gke" {
  source       = "../../modules/gke"
  project_id   = var.project_id
  region       = var.region
  cluster_name = "dev-cluster"
  min_nodes    = 1
  max_nodes    = 5
  machine_type = "e2-standard-2"
}
