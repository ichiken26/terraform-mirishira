variable "project_id" {
  description = "Google CloudのプロジェクトID"
  type        = string
}

variable "region" {
  description = "リソースを作る場所"
  type        = string
  default     = "asia-northeast1"
}

variable "state_bucket" {
  description = "State を置いているバケット名（bootstrap の output）"
  type        = string
}

variable "image" {
  description = "Cloud Run で最初に動かすImageのURL"
  type        = string
}

variable "cloudflare_account_id" {
  description = "CloudflareのアカウントID"
  type        = string
}

variable "workers_subdomain" {
  description = "Workersの <ここ>.workers.dev の部分"
  type        = string
}

variable "allowed_email" {
  description = "ログインを許可するメールアドレス"
  type        = string
}
