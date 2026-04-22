terraform {
  required_providers {
    kubernetes = {
      source  = "hashicorp/kubernetes"
      version = "~> 2.23"
    }
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

#local Kind cluster
provider "kubernetes" {
  config_path    = "~/.kube/config"
  config_context = "kind-devsecops-cluster"
}

#LocalStack
provider "aws" {
  access_key                  = "test"
  secret_key                  = "test"
  region                      = "us-east-1"
  skip_credentials_validation = true
  skip_metadata_api_check     = true
  skip_requesting_account_id  = true
  s3_use_path_style           = true # LocalStack S3

  endpoints {
    s3 = "http://localhost:4566"
  }
}

# --- KUBERNETES RESOURCES ---

#Isolated namespaces
resource "kubernetes_namespace" "infra_namespaces" {
  for_each = toset(["dev", "prod", "vault", "kong", "database"])

  metadata {
    name = each.key
  }
}

# --- AWS (LOCALSTACK) RESOURCES ---
resource "aws_s3_bucket" "app_uploads" {
  bucket = "enterprise-app-uploads-bucket"
}
