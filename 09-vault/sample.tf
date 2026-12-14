
provider "vault" {
  address        = "http://13.220.88.2:8200/"
  token          = var.token
}

variable "token"{}

data "vault_generic_secret" "vault" {
  path = "secret/kv/demo"
}