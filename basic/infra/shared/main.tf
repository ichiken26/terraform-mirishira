# dev と prod で 1つずつあれば十分なものをまとめた構成

# Google Cloud はサービスごとにAPIを「有効化」しないと使えない
locals {
  services = [
    "artifactregistry.googleapis.com",
    "run.googleapis.com",
    "iam.googleapis.com",
    "secretmanager.googleapis.com",
  ]
}

resource "google_project_service" "this" {
  for_each = toset(local.services)

  service            = each.value
  disable_on_destroy = false
}

# Image の置き場所
# dev で動作確認したImageをそのまま prod でも使う
resource "google_artifact_registry_repository" "calc" {
  repository_id = "calc"
  location      = var.region
  format        = "DOCKER"
  description   = "四則演算APIのImage"

  depends_on = [google_project_service.this]
}

# ログイン方法として Google を登録する（IdP = Identity Provider）
resource "cloudflare_zero_trust_access_identity_provider" "google" {
  account_id = var.cloudflare_account_id
  name       = "Google"
  type       = "google"

  config = {
    client_id     = var.google_oauth_client_id
    client_secret = var.google_oauth_client_secret
  }
}
