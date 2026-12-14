
provider "vault" {
  address        = "http://13.220.88.2:8200/"
  token          = var.token
}

variable "token"{}

data "vault_generic_secret" "sample" {
  path = "secret/kv/demo"
}

output "secret" {
  value = data.vault_generic_secret.sample
  sensitive = true
}

resource "local_file" "foo" {
  content  = data.vault_generic_secret.sample.data["mypass"]
  filename = "/tmp/secret"
}