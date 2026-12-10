# Create the EC2 instance
provider "aws" {}

resource "aws_instance" "web" {
  ami           = "ami-0eec78ea4cbaaf5bd"
  instance_type = "t3.micro"


  tags = {
    Name = "web"
  }
}