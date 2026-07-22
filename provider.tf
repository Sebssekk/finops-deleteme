terraform {
  required_providers {
    google = {
      source  = "hashicorp/google"
      version = "7.40.0"
    }
  }
}

provider "google" {
  # Configuration options
  project = var.project_id
  region = var.region
}

variable "project_id" {
  type = string
  description = "The ID of the gcp project"
}

variable "region" {
  type = string
  description = "The default GCP region"
}