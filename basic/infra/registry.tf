# Docker Image の置き場所（Docker編⑮の Container Registry）
resource "google_artifact_registry_repository" "calc" {
  repository_id = "calc"
  location      = var.region
  format        = "DOCKER"
  description   = "四則演算APIのImage"

  depends_on = [google_project_service.this]
}
