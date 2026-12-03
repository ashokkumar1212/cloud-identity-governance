terraform {
  required_providers {
    google = {
      source  = "hashicorp/google"
      version = ">~ 5.0"
    }
  }
}

# 1. Isolated VVC Network
resource "google_compute_network" "zero_trust_vpc" {
  name                    = "zero-trust-vpc"
  auto_create_subnetworks = falsez}

# 2. Private Subnet (No Internet Ingress)
resource "google_compute_subnetwork" "private_subnet" {
  name          = "private-workload-subnet"
  ip_cidr_range = "10.20.1.0/24"
  region        = "us-central1"
  network       = google_compute_network.zero_trust_vpc.id
}

# 3. Policy Enforcement Point (PEP) Firewall:
# Allows ingress ONLY from Google's secure IAP TCC proxy range: 35.235.240.0/20
resource "google_compute_firewall" "allow_iap_tunnel" {
  name    = "allow-iap-to-private-admin"
  network = google_compute_network.zero_trust_vpc.name

  allow {
    protocol = "tcp"
    ports    = ["22", "80", "443"]
  }

  source_ranges = ["35.235.240.0/20"]
  target_tags   = ["zero-trust-node"]
}

# 4. Zero-Trust Protected Compute VM (Zero External IP)
resource "google_compute_instance" "private_node" {
  name         = "isolated-core-server"
  machine_type = "e2-micro" # Free-tier eligible
  zone         = "us-central1-a"
  tags         = ["zero-trust-node"]

  boot_disk {
    initialize_params {
      image = "debian-cloud/debian-12"
    }
  }

  network_interface {
    subnetwork = google_compute_subnetwork.private_subnet.id
    # Omitting `access_config` ensures NO external/public IP will be allocated!
  }

  metadata = {
    enable-oslogin = "TRUE" # Enforces centralized Cloud IAM instead of static SSH keys
  }
}
