resource "null_resource" "dummy" {
  count = 10
}

provider "aws" {}

resource "aws_instance" "web" {
  count = 2
  ami           = "ami-0eec78ea4cbaaf5bd"
  instance_type = "t3.micro"


  tags = {
    Name = "web-${count.index +1}"
  }
}