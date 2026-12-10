variable "x1" {
  default = "abc"
}

output "x1" {
  value = var.x1
}

output "x2" {
  value = "value of x1 is ${var.x1}"
}

#data types

# String , need to be given in double quotes
#number no need to of quotes
# boolean no need of quote

# variable types
# plain
# list
# map / dict

variable "plain"{
  default = "abc"
}

variable "list"{
  default = ["abc", 123, true]
}

variable "map1" {
  default = {
    name = "devops"
    skills = "engineer"
  }
}

output "list1_value1" {
  value = var.list[0]
}

output "map2" {
  value = var.map1["name"]
}

variable "x2" {}

variable "x3" {}

output "x3" {
  value = var.x3
}

variable "x4" {}

output "x4" {
  value = var.x4
}