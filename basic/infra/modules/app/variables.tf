variable "env" {
  description = "環境名、リソース名の末尾に付く（dev / prod）"
  type        = string

  validation {
    condition     = contains(["dev", "prod"], var.env)
    error_message = "env は dev か prod にしてください"
  }
}

variable "region" {
  description = "リソースを作る場所"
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

variable "google_idp_id" {
  description = "shared で作った Google ログインのID"
  type        = string
}

variable "allowed_email" {
  description = "ログインを許可するメールアドレス"
  type        = string
}
