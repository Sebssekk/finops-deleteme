resource "google_compute_network" "demo_vpc" {
  name                    = "demo-vpc"
  auto_create_subnetworks = false
}

resource "google_compute_subnetwork" "demo_subnet" {
  name          = "demo-subnet"
  ip_cidr_range = "192.168.1.0/24"
  region        = var.region
  network       = google_compute_network.demo_vpc.id
  private_ip_google_access = true
}

# Firewall: Allow internal mock traffic based on network tags
resource "google_compute_firewall" "demo_allow_internal_traffic" {
  name    = "demo-allow-internal"
  network = google_compute_network.demo_vpc.name

  allow {
    protocol = "tcp"
    ports    = ["8080"]
  }
  
  source_tags = ["demo-app"]
  target_tags = ["demo-app"]
  description = "Allow internal mock application traffic between tagged instances"
}

# Firewall: Allow SSH from Identity-Aware Proxy (IAP)
resource "google_compute_firewall" "allow_iap_ssh" {
  name    = "demo-allow-iap-ssh"
  network = google_compute_network.demo_vpc.name

  allow {
    protocol = "tcp"
    ports    = ["22"]
  }

  source_ranges = ["35.235.240.0/20"] # Official GCP IAP IP Range
  target_tags   = ["demo-app"]
  description   = "Allow SSH access from the GCP Console via IAP"
}