# Terraform block - configuraci??n de Terraform itself
terraform {
  required_providers {
    # Proveedor de Kubernetes
    kubernetes = {
      source  = "hashicorp/kubernetes"
      version = "2.23.0"
    }
    
    # Proveedor de Helm (opcional, pero ??til)
    helm = {
      source  = "hashicorp/helm"
      version = "2.11.0"
    }
  }
  
  required_version = ">= 1.0"
}

# Provider block - configuraci??n del proveedor Kubernetes
provider "kubernetes" {
  config_path = "~/.kube/config"  # Usa tu config de kubectl
}

# Provider block para Helm
provider "helm" {
  kubernetes {
    config_path = "~/.kube/config"
  }
}

# Primer recurso: Namespace
resource "kubernetes_namespace" "terraform_demo" {
  metadata {
    name = "terraform-demo-ns"
    labels = {
      created-by = "terraform"
      project    = "learning"
    }
  }
}

# Segundo recurso: ConfigMap simple
resource "kubernetes_config_map" "demo_config" {
  metadata {
    name      = "terraform-demo-config"
    namespace = kubernetes_namespace.terraform_demo.metadata[0].name
  }

  data = {
    "app_name"    = "Terraform Learning App"
    "environment" = "development"
    "created_at"  = "2024"
  }
}

# Output values - para ver resultados
output "namespace_name" {
  value = kubernetes_namespace.terraform_demo.metadata[0].name
}

output "configmap_name" {
  value = kubernetes_config_map.demo_config.metadata[0].name
}

# Namespace usando variables
resource "kubernetes_namespace" "advanced_demo" {
  metadata {
    name = var.namespace_name
    labels = {
      environment = var.environment
      managed-by  = "terraform"
    }
  }
}

# Deployment actualizado con variables
resource "kubernetes_deployment" "advanced_nginx" {
  metadata {
    name      = "nginx-advanced-demo"
    namespace = kubernetes_namespace.advanced_demo.metadata[0].name
  }

  spec {
    replicas = var.deployment_replicas

    selector {
      match_labels = {
        app = "nginxAdvanced"
      }
    }

    template {
      metadata {
        labels = {
          app = "nginxAdvanced"
          environment = var.environment
        }
      }

      spec {
        container {
          image = "nginx:1.25"
          name  = "nginx-container"

          port {
            container_port = 80
          }
          
          resources {
            requests = {
              cpu    = "100m"
              memory = "128Mi"
            }
            limits = {
              cpu    = "500m"
              memory = "256Mi"
            }
          }
        }
      }
    }
  }
}
