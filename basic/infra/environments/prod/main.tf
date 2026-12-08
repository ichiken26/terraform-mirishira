# shared 構成の output を読む（Google ログインのIDを使うため）
data "terraform_remote_state" "shared" {
  backend = "gcs"
  config = {
    bucket = var.state_bucket
    prefix = "basic/shared"
  }
}

module "app" {
  source = "../../modules/app"

  env                   = "prod"
  region                = var.region
  image                 = var.image
  cloudflare_account_id = var.cloudflare_account_id
  workers_subdomain     = var.workers_subdomain
  google_idp_id         = data.terraform_remote_state.shared.outputs.google_idp_id
  allowed_email         = var.allowed_email
}
