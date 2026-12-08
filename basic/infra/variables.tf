variable "project_id" {
  description = "Google CloudのプロジェクトID"
  type        = string
}

variable "region" {
  description = "リソースを作る場所、asia-northeast1 は東京"
  type        = string
  default     = "asia-northeast1"
}
