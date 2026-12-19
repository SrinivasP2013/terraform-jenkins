terraform {
  required_providers {
    local = {
      source  = "hashicorp/local"
      version = "~> 2.5"
    }
  }
}

provider "local" {}

resource "local_file" "demo" {
  filename = "${path.module}/jenkins-demo.txt"
  content  = "Terraform integrated with Jenkins successfully!"
}
