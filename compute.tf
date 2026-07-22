resource "google_compute_instance" "web_portal_vm" {
  count = 2
  name         = "demo-vm-0${count.index}"
  machine_type = "n2-standard-8"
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