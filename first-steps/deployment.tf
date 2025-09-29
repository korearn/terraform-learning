resource "kubernetes_deployment" "nginx_demo" {
  metadata {
    name      = "nginx-terraform-demo"
    namespace = kubernetes_namespace.terraform_demo.metadata[0].name
  }

  spec {
    replicas = 2

    selector {
      match_labels = {
        app = "nginxDemo"
      }
    }

    template {
      metadata {
        labels = {
          app = "nginxDemo"
        }
      }

      spec {
        container {
          image = "nginx:1.25"
          name  = "nginx-container"

          port {
            container_port = 80
          }
        }
      }
    }
  }
}
