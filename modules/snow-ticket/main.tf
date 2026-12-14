terraform {
  required_providers {
    restapi = {
      source = "Mastercard/restapi"
    }
  }
}

resource "restapi_object" "this" {
  path = "/incident"

  data = jsonencode({
    short_description = var.short_description
    description       = var.description
    urgency           = var.urgency
    impact            = var.impact
  })
}