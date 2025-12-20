resource "google_compute_instance" "vm_instance" {
 name         = var.instance_name
 machine_type = var.machine_type
  zone         = var.zone

  boot_disk {
    initialize_params {
      image = "ubuntu-os-cloud/ubuntu-2204-lts" 
    }
  }

  network_interface {
    network = "default"
    access_config {}
  }
  tags = var.enable_http ? ["http-server"] : []
}
resource "google_compute_firewall" "default_firewall" {
  count   = var.enable_http ? 1 : 0
  name    = "allow-http-access"
  network = "default"

  allow {
    protocol = "tcp"
    ports    = ["80"]
  }

  source_ranges = ["0.0.0.0/0"]
  target_tags   = ["http-server"]
}