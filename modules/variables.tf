variable "short_description" {
  type = string
}

variable "description" {
  type    = string
  default = "Created via Terraform module."
}

variable "urgency" {
  type    = string
  default = "3"
}

variable "impact" {
  type    = string
  default = "3"
}