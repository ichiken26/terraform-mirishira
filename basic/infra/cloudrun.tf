# Cloud Run 上でAPIが名乗る「身分証」
# 何も指定しないと強い権限を持つ既定のサービスアカウントが使われるので、専用のものを作る
resource "google_service_account" "api" {
  account_id   = "calc-api"
  display_name = "四則演算APIの実行用"

  depends_on = [google_project_service.this]
}

resource "google_cloud_run_v2_service" "api" {
  name     = "calc-api"
  location = var.region

  # true だと terraform destroy で消せない
  # 練習用なので false にしておく
  deletion_protection = false

  template {
    service_account = google_service_account.api.email

    scaling {
      max_instance_count = 1
    }

    containers {
      image = var.image
    }
  }

  lifecycle {
    # Imageの更新はアプリのデプロイ（⑥⑧）の仕事
    # Terraformは最初の1回だけ指定する
    # gcloud でデプロイすると client / client_version も書き換わるので、一緒に無視する
    ignore_changes = [
      template[0].containers[0].image,
      client,
      client_version,
    ]
  }

  depends_on = [google_project_service.this]
}

# allUsers に invoker を付けると、URLを知っている人なら誰でも呼べるようになる
# ⑥で裏口を塞ぐまでの仮の状態
resource "google_cloud_run_v2_service_iam_member" "public" {
  name     = google_cloud_run_v2_service.api.name
  location = google_cloud_run_v2_service.api.location
  role     = "roles/run.invoker"
  member   = "allUsers"
}
