module "ticket002_test" {
  source = "./modules/snow-ticket"

  short_description = "Testing Ticket Creation via Terraform"
  description       = "This tickets was created via Terraform module for testing purposes."
  urgency           = "1"
  impact            = "2"
}

output "testing_tf_ticket" {
  value = module.ticket002_test.ticket_number
}