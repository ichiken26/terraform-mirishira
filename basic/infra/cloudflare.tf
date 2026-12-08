# APIトークンは環境変数 CLOUDFLARE_API_TOKEN から自動で読まれる
provider "cloudflare" {}

variable "cloudflare_account_id" {
  description = "CloudflareのアカウントID（ダッシュボードのURLやWorkersの画面で確認できる）"
  type        = string
}

# 計算履歴を保存するDB
# テーブルはTerraformではなく、wrangler のマイグレーションで作る
resource "cloudflare_d1_database" "history" {
  account_id = var.cloudflare_account_id
  name       = "calc-history"
}

output "d1_database_id" {
  description = "worker/wrangler.jsonc の database_id に書く値"
  value       = cloudflare_d1_database.history.uuid
}
