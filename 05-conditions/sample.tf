provider "aws" {}

resource "aws_instance" "web" {
  ami           = "ami-0eec78ea4cbaaf5bd"
  instance_type = var.instance_type == "" ? "t3.micro" : var.instance_type

  tags = {
    Name = "web"
  }
}

variable "instance_type" {}

#conditions
# string == , !=
# numbers ==, !=, > ,>= < <=
# boolean { var.boolean ? true_val : false_val }

#conditions can also be used in cases to determine whether to create a resource or not
resource "null_resource" "test"{
  count = var.input == "" ? 0 : 1
}

variable input {}