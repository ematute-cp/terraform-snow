terraform {
  required_providers {
    restapi = {
      source  = "Mastercard/restapi"
      version = "~> 1.18"
    }
  }
}

variable "snow_instance_url" {
  type        = string
}

variable "snow_password" {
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