output "image_repository" {
  description = "docker push する先のURL（この後ろに /api:タグ を付ける）"
  value       = "${var.region}-docker.pkg.dev/${var.project_id}/${google_artifact_registry_repository.calc.repository_id}"
}

output "google_idp_id" {
  description = "dev / prod の Access から使う Google ログインのID"
  value       = cloudflare_zero_trust_access_identity_provider.google.id
}
