# Workers と Cloud Run だけが知っている合言葉
# ephemeral（一時的な値）なので、生成した値は State に保存されない
ephemeral "random_password" "api_key" {
  length  = 32
  special = false
}

# Secret の「入れ物」
resource "google_secret_manager_secret" "api_key" {
  secret_id = "calc-api-key"

  replication {
    auto {}
  }

  depends_on = [google_project_service.this]
}

# 入れ物に入れる「中身」
# secret_data_wo の wo は write-only（書き込むだけで State に残さない）の意味
# 合言葉を作り直したいときは secret_data_wo_version を 2, 3, ... と上げる
resource "google_secret_manager_secret_version" "api_key" {
  secret                 = google_secret_manager_secret.api_key.id
  secret_data_wo         = ephemeral.random_password.api_key.result
  secret_data_wo_version = 1
}

# Cloud Run の実行用サービスアカウントに、この Secret だけを読む権限を付ける
resource "google_secret_manager_secret_iam_member" "api" {
  secret_id = google_secret_manager_secret.api_key.id
  role      = "roles/secretmanager.secretAccessor"
  member    = google_service_account.api.member
}
