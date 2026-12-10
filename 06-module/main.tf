module "sample"{
  source = "./sample-module"
  instance_type = var.instance_type
}

variable "instance_type" {

  instance_type = "t3.micr0"
}