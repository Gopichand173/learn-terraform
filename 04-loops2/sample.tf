resource "null_resource" "dummy" {
  count = 10
}

provider "aws" {}

variable "instances"{
  default = {
    frontend = {
      name = "frontend"
      instance_type = "t3.micro"

    }
    catalogue = {
      name = "catalogue"
      instance_type = "t3.micro"

    }
  }
}

resource "aws_instance" "web" {
  for_each      = var.instances
  ami           = "ami-0eec78ea4cbaaf5bd"
  instance_type = each.value["instance_type"]


  tags = {
    Name = each.key
  }
}