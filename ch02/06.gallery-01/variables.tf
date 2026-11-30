variable "instance_type" {
  type    = string
  default = "t3.small"

  validation {
    condition     = contains(["t3.micro", "t3.small"], var.instance_type)
    error_message = "instance type은 t3.micro, t3.email 중에 하나여야 합니다."
  }
}

variable "service_port" {
  type    = number
  default = 80
}

variable "cidr_blocks" {
  type    = list(string)
  default = ["127.0.0.0/32"]
}
