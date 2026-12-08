# Workers と Cloud Run だけが知っている合言葉
# ephemeral なので State に保存されない
ephemeral "random_password" "api_key" {
  length  = 32
  special = false
}

resource "google_secret_manager_secret" "api_key" {
  secret_id = "calc-api-key-${var.env}"

  replication {
    auto {}
  }
}

# 合言葉を作り直したいときは secret_data_wo_version を 2, 3, ... と上げる
resource "google_secret_manager_secret_version" "api_key" {
  secret                 = google_secret_manager_secret.api_key.id
  secret_data_wo         = ephemeral.random_password.api_key.result
  secret_data_wo_version = 1
}

resource "google_secret_manager_secret_iam_member" "api" {
  secret_id = google_secret_manager_secret.api_key.id
  role      = "roles/secretmanager.secretAccessor"
  member    = google_service_account.api.member
}
