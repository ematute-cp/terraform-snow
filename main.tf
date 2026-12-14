terraform {
  required_providers {
    restapi = {
      source  = "Mastercard/restapi"
      version = "~> 1.18"
    }
  }
}

variable "snow_instance_url" {
  description = "Your PDI URL, e.g., https://service-now.com"
  type        = string
}

variable "snow_password" {
  description = "Your PDI admin password"
  type        = string
  sensitive   = true
}

provider "restapi" {
  uri                  = "${var.snow_instance_url}/api/now/table"
  username             = "admin"
  password             = var.snow_password
  write_returns_object = true
  id_attribute         = "result/sys_id"

  headers = {
    "Content-Type" = "application/json"
    "Accept"       = "application/json"
  }
}

resource "restapi_object" "test_incident" {
  path = "/incident"
  data = jsonencode({
    short_description = "Hello from Terraform!"
    description       = "This is a basic integration test created via Terraform CLI."
    urgency           = "3"
    impact            = "3"
  })
}

output "created_ticket_number" {
  value = jsondecode(restapi_object.test_incident.api_response).result.number
}