module "ticket001_test" {
  source = "./modules/snow-ticket"

  short_description = "Hello from Terraform!"
  description       = "This is a basic integration test created via Terraform CLI."
  urgency           = "3"
  impact            = "3"
}

output "created_ticket_number" {
  value = module.ticket001_test.ticket_number
}