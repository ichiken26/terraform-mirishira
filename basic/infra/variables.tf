variable "project_id" {
  description = "Google CloudのプロジェクトID"
  type        = string
}

variable "region" {
  description = "リソースを作る場所、asia-northeast1 は東京"
  type        = string
  default     = "asia-northeast1"
}

variable "image" {
  description = "Cloud Run で最初に動かすImageのURL（例: asia-northeast1-docker.pkg.dev/PROJECT/calc/api:v1）"
  type        = string
}
