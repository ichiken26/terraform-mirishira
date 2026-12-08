# Google Cloud はサービスごとにAPIを「有効化」しないと使えない
# disable_on_destroy = false にしておくと、destroy してもAPIは無効化されない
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
