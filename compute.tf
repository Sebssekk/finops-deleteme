resource "google_compute_instance" "web_portal_vm" {
  name         = "demo-vm-01"
  machine_type = "e2-small"
  zone         = "${var.region}-a" 
  
  labels = {
    "environment" = "dev"
    "owner" = "seb"
    "service" = "x"
  }

  boot_disk {
    initialize_params { image = "debian-cloud/debian-13" }
  }

  network_interface {
    network    = google_compute_network.demo_vpc.id
    subnetwork = google_compute_subnetwork.demo_subnet.id
    access_config {} 
  }
}