output "api_url" {
  description = "Cloud Run が発行したURL（wrangler.jsonc の API_URL に書く）"
  value       = google_cloud_run_v2_service.api.uri
}

output "d1_database_id" {
  description = "wrangler.jsonc の database_id に書く値"
  value       = cloudflare_d1_database.history.uuid
}

output "app_url" {
  description = "ブラウザで開くURL"
  value       = "https://${cloudflare_zero_trust_access_application.calc.domain}"
}

output "api_key_secret" {
  description = "合言葉が入っている Secret Manager の名前"
  value       = google_secret_manager_secret.api_key.secret_id
}
