# State を置くバケットを作る構成
# 「Stateの置き場所のState」はどこにも置けないので、この構成だけは手元（ローカル）にStateを持つ
terraform {
  required_version = ">= 1.11"

  required_providers {
    google = {
      source  = "hashicorp/google"
      version = "~> 7.0"
    }
  }
}

provider "google" {
  project = var.project_id
  region  = var.region
}

variable "project_id" {
  description = "Google CloudのプロジェクトID"
  type        = string
}

variable "region" {
  description = "バケットを作る場所"
  type        = string
  default     = "asia-northeast1"
}

resource "google_storage_bucket" "tfstate" {
  # バケット名は世界で一意である必要があるので、プロジェクトIDを付ける
  name     = "${var.project_id}-tfstate"
  location = var.region

  # 誤って State を上書き・削除しても戻せるように、過去の版を残す
  versioning {
    enabled = true
  }

  uniform_bucket_level_access = true
  public_access_prevention    = "enforced"

  lifecycle {
    prevent_destroy = true
  }
}

output "state_bucket" {
  description = "他の構成の backend に指定するバケット名"
  value       = google_storage_bucket.tfstate.name
}
