variable "namespace_name" {
  description = "Nombre del namespace a crear"
  type        = string
  default     = "terraform-advanced-demo"
}

variable "deployment_replicas" {
  description = "N??mero de r??plicas del deployment"
  type        = number
  default     = 3
}

variable "environment" {
  description = "Entorno de despliegue"
  type        = string
  default     = "development"
  
  validation {
    condition     = contains(["development", "staging", "production"], var.environment)
    error_message = "El entorno debe ser: development, staging o production."
  }
}
