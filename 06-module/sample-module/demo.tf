resource "null_resource" "test"{

}

resource "aws_instance" "web" {
  ami           = "ami-0eec78ea4cbaaf5bd"
  instance_type = var.instance_type

  tags = {
    Name = "web"
  }
}

variable "instance_type"{
}