# 計算履歴を保存するDB
# テーブルは wrangler のマイグレーションで作る
resource "cloudflare_d1_database" "history" {
  account_id = var.cloudflare_account_id
  name       = "calc-history-${var.env}"
}

# 「このメールアドレスの人だけ通す」というルール
resource "cloudflare_zero_trust_access_policy" "only_me" {
  account_id = var.cloudflare_account_id
  name       = "自分だけ（${var.env}）"
  decision   = "allow"

  include = [
    { email = { email = var.allowed_email } },
  ]
}

# 門番を立てる場所
# wrangler deploy --env ${var.env} で作られる Worker のURLを守る
resource "cloudflare_zero_trust_access_application" "calc" {
  account_id = var.cloudflare_account_id
  name       = "四則演算（${var.env}）"
  type       = "self_hosted"
  domain     = "calc-worker-${var.env}.${var.workers_subdomain}.workers.dev"

  allowed_idps              = [var.google_idp_id]
  auto_redirect_to_identity = true
  session_duration          = "24h"

  policies = [
    { id = cloudflare_zero_trust_access_policy.only_me.id, precedence = 1 },
  ]
}
