output "ticket_number" {
  value = jsondecode(restapi_object.this.api_response).result.number
}