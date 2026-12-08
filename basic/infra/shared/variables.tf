variable "project_id" {
  description = "Google CloudのプロジェクトID"
  type        = string
}

variable "region" {
  description = "リソースを作る場所、asia-northeast1 は東京"
  type        = string
  default     = "asia-northeast1"
}

variable "cloudflare_account_id" {
  description = "CloudflareのアカウントID"
  type        = string
}

variable "google_oauth_client_id" {
  description = "Google Cloud のコンソールで手作業で作った OAuth クライアントのID"
  type        = string
}

variable "google_oauth_client_secret" {
  description = "同じく OAuth クライアントのシークレット"
  type        = string
  sensitive   = true
}
