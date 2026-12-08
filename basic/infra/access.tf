variable "workers_subdomain" {
  description = "Workersの <ここ>.workers.dev の部分（ダッシュボードのWorkersの画面で確認できる）"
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

variable "allowed_email" {
  description = "ログインを許可する自分のGoogleアカウントのメールアドレス"
  type        = string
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

# 「このメールアドレスの人だけ通す」というルール
resource "cloudflare_zero_trust_access_policy" "only_me" {
  account_id = var.cloudflare_account_id
  name       = "自分だけ"
  decision   = "allow"

  include = [
    { email = { email = var.allowed_email } },
  ]
}

# 門番を立てる場所
# Workers の workers.dev のURLを守る
resource "cloudflare_zero_trust_access_application" "calc" {
  account_id = var.cloudflare_account_id
  name       = "四則演算"
  type       = "self_hosted"
  domain     = "calc-worker.${var.workers_subdomain}.workers.dev"

  allowed_idps              = [cloudflare_zero_trust_access_identity_provider.google.id]
  auto_redirect_to_identity = true
  session_duration          = "24h"

  policies = [
    { id = cloudflare_zero_trust_access_policy.only_me.id, precedence = 1 },
  ]
}

output "app_url" {
  description = "ブラウザで開くURL"
  value       = "https://${cloudflare_zero_trust_access_application.calc.domain}"
}
