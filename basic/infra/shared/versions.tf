terraform {
  required_version = ">= 1.11"

  # bucket は環境によって違うので、terraform init -backend-config="bucket=..." で渡す
  backend "gcs" {
    prefix = "basic/shared"
  }

  required_providers {
    google = {
      source  = "hashicorp/google"
      version = "~> 7.0"
    }
    cloudflare = {
      source  = "cloudflare/cloudflare"
      version = "~> 5.0"
    }
  }
}

provider "google" {
  project = var.project_id
  region  = var.region
}

# APIトークンは環境変数 CLOUDFLARE_API_TOKEN から自動で読まれる
provider "cloudflare" {}
