terraform {
  required_providers {
    kind = {
      source = "tehcyx/kind"
    }
  }
}

variable "nom" {
  type = string
}

resource "kind_cluster" "this" {
  name           = var.nom
  wait_for_ready = true
}

output "endpoint" {
  value = kind_cluster.this.endpoint
}

output "client_certificate" {
  value = kind_cluster.this.client_certificate
}

output "client_key" {
  value     = kind_cluster.this.client_key
  sensitive = true
}

output "cluster_ca_certificate" {
  value = kind_cluster.this.cluster_ca_certificate
}
