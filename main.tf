resource "google_project_service" "compute_api" {
  project = var.project_id
  service = "compute.googleapis.com"
}

module "compute_instance1" {
  source         = "./modules/vm"
  zone           = var.zone
  instance_name  = "barath-demo"
  machine_type   = "e2-micro"
}

module "compute_instance2" {
  source         = "./modules/vm"
  zone           = "us-central1-b"
  instance_name  = "barath-demo-vm2"
  machine_type   = "e2-small"
  enable_http   = false
}

resource "google_storage_bucket" "barath_11" {
   name          = "bucket_cicd-demo83"
   location      = "us-central1"
   force_destroy = true  
   uniform_bucket_level_access = true
   labels = {
     environment = "test"
     team        = "team_a"
   }
}

