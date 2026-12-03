terraform {
  required_providers {
    random = {
      source  = "hashicorp/random"
      version = "~> 3.0"
    }
  }
}

# Переменные конфигурации системы / «программы»
variable "app_name" {
  type        = string
  description = "Имя приложения для конфигурации системы"
  default     = "demo-app"
}

variable "environment" {
  type        = string
  description = "Окружение (dev, stage, prod)"
  default     = "dev"
}

variable "api_token" {
  type        = string
  description = "Секретный токен или ключ доступа для конфигурации системы"
  sensitive   = true
}

# Ресурс, моделирующий идентификатор экземпляра программы на основе переменных
resource "random_pet" "service_instance" {
  prefix = "${var.app_name}-${var.environment}"
  length = 3
}

output "configured_service_id" {
  value       = random_pet.service_instance.id
  description = "Сгенерированный идентификатор экземпляра программы"
}

output "active_environment" {
  value       = var.environment
  description = "Текущее окружение из переменных"
}
