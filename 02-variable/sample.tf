variable "x1" {
  default = "abc"
}

output "x1" {
  value = var.x1
}

output "x2" {
  value = "value of x1 is $(var.x1)"
}