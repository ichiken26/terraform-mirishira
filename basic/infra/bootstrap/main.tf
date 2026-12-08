# State を置くバケットを作る構成
# 「Stateの置き場所のState」はどこにも置けないので、この構成だけは手元（ローカル）にStateを持つ
terraform {
  required_version = ">= 1.11"

  required_providers {
    google = {
      source  = "hashicorp/google"
      version = "~> 7.0"
    }
  }
}

provider "google" {
  project = var.project_id
  region  = var.region
}

variable "project_id" {
  description = "Google CloudのプロジェクトID"
  type        = string
}

variable "region" {
  description = "バケットを作る場所"
  type        = string
  default     = "asia-northeast1"
}

variable "github_repository" {
  description = "GitHub Actions からの認証を許可するリポジトリ（例: your-name/terraform-mirishira）"
  type        = string
}

# bootstrap で使うAPI
# IAM まわりは WIF（⑧）のために必要
resource "google_project_service" "bootstrap" {
  for_each = toset([
    "cloudresourcemanager.googleapis.com",
    "iam.googleapis.com",
    "iamcredentials.googleapis.com",
    "sts.googleapis.com",
  ])

  service            = each.value
  disable_on_destroy = false
}

resource "google_storage_bucket" "tfstate" {
  # バケット名は世界で一意である必要があるので、プロジェクトIDを付ける
  name     = "${var.project_id}-tfstate"
  location = var.region

  # 誤って State を上書き・削除しても戻せるように、過去の版を残す
  versioning {
    enabled = true
  }

  uniform_bucket_level_access = true
  public_access_prevention    = "enforced"

  lifecycle {
    prevent_destroy = true
  }
}

# ---------------------------------------------------------------
# ⑧ GitHub Actions から鍵なしで Google Cloud を操作するための設定（WIF）
# ---------------------------------------------------------------

# GitHub Actions が名乗る「身分証」
resource "google_service_account" "github_actions" {
  account_id   = "github-actions"
  display_name = "GitHub Actions から Terraform とデプロイを実行する"

  depends_on = [google_project_service.bootstrap]
}

# この身分証に付ける権限
# 練習用に広めにしている（本番では plan 用と apply 用に分けて絞る）
resource "google_project_iam_member" "github_actions" {
  for_each = toset([
    "roles/editor",
    "roles/run.admin",
    "roles/secretmanager.admin",
  ])

  project = var.project_id
  role    = each.value
  member  = google_service_account.github_actions.member
}

# 「GitHub が発行した身分証明（OIDCトークン）を信用する」ための受付
resource "google_iam_workload_identity_pool" "github" {
  workload_identity_pool_id = "github"
  display_name              = "GitHub Actions"

  depends_on = [google_project_service.bootstrap]
}

resource "google_iam_workload_identity_pool_provider" "github" {
  workload_identity_pool_id          = google_iam_workload_identity_pool.github.workload_identity_pool_id
  workload_identity_pool_provider_id = "github-actions"
  display_name                       = "GitHub Actions"

  oidc {
    issuer_uri = "https://token.actions.githubusercontent.com"
  }

  attribute_mapping = {
    "google.subject"       = "assertion.sub"
    "attribute.repository" = "assertion.repository"
  }

  # 自分のリポジトリ以外の GitHub Actions は門前払いに
  attribute_condition = "assertion.repository == \"${var.github_repository}\""
}

# 自分のリポジトリの GitHub Actions だけが、上の身分証を借りられるように
resource "google_service_account_iam_member" "github_actions_wif" {
  service_account_id = google_service_account.github_actions.name
  role               = "roles/iam.workloadIdentityUser"
  member             = "principalSet://iam.googleapis.com/${google_iam_workload_identity_pool.github.name}/attribute.repository/${var.github_repository}"
}

output "workload_identity_provider" {
  description = "GitHub の Variables（GCP_WIF_PROVIDER）に登録する値"
  value       = google_iam_workload_identity_pool_provider.github.name
}

output "github_actions_service_account" {
  description = "GitHub の Variables（GCP_SERVICE_ACCOUNT）に登録する値"
  value       = google_service_account.github_actions.email
}

output "state_bucket" {
  description = "他の構成の backend に指定するバケット名"
  value       = google_storage_bucket.tfstate.name
}
