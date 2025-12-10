terraform {
  required_providers {
    google = {
      source  = "hashicorp/google"
      version = "5.14.0"
    }
  }
}

provider "google" {
  credentials = file("C:/gcp/terraform-key.json")
  project     = "poc-k3s-nats-wasm"
  region      = "europe-west1"
  zone        = "europe-west1-b"
}

resource "google_compute_instance" "vm" {
  name         = "poc-vm"
  machine_type = "e2-medium" # 2 vCPU, 4GB RAM
  zone         = "europe-west1-b"

  boot_disk {
    initialize_params {
      image = "ubuntu-os-cloud/ubuntu-2204-lts"
      size  = 30
    }
  }

  network_interface {
    network       = "default"
    access_config {}
  }

  metadata_startup_script = file("${path.module}/startup.sh")
}
