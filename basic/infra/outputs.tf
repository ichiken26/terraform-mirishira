output "image_repository" {
  description = "docker push する先のURL（この後ろに /api:タグ を付ける）"
  value       = "${var.region}-docker.pkg.dev/${var.project_id}/${google_artifact_registry_repository.calc.repository_id}"
}

output "api_url" {
  description = "Cloud Run が発行したURL"
  value       = google_cloud_run_v2_service.api.uri
}
