resource "google_storage_bucket" "web_portal_assets" {
  name          = "${var.project_id}-web-portal-assets-dev"
  location      = "US"
  force_destroy = true
}