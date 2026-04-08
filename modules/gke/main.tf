variable "project_id" {}
variable "region" {}
variable "cluster_name" {}
variable "min_nodes"    { default = 1 }
variable "max_nodes"    { default = 10 }
variable "machine_type" { default = "e2-standard-4" }

resource "google_container_cluster" "primary" {
  name     = var.cluster_name
  location = var.region
  project  = var.project_id
  remove_default_node_pool = true
  initial_node_count       = 1
  workload_identity_config { workload_pool = "${var.project_id}.svc.id.goog" }
  network_policy { enabled = true }
  addons_config {
    horizontal_pod_autoscaling { disabled = false }
    http_load_balancing        { disabled = false }
  }
}

resource "google_container_node_pool" "primary" {
  name     = "${var.cluster_name}-pool"
  cluster  = google_container_cluster.primary.name
  location = var.region
  project  = var.project_id
  autoscaling { min_node_count = var.min_nodes; max_node_count = var.max_nodes }
  management { auto_repair = true; auto_upgrade = true }
  node_config {
    machine_type = var.machine_type
    disk_size_gb = 100
    disk_type    = "pd-ssd"
    workload_metadata_config { mode = "GKE_METADATA" }
    oauth_scopes = ["https://www.googleapis.com/auth/cloud-platform"]
  }
}

output "cluster_name"     { value = google_container_cluster.primary.name }
output "cluster_endpoint" { value = google_container_cluster.primary.endpoint; sensitive = true }
