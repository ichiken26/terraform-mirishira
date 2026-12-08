variable "name" {
  description = "挨拶する相手の名前"
  type        = string
  default     = "Terraform"
}

variable "excited" {
  description = "true にすると語尾に ! が付く"
  type        = bool
  default     = false
}

locals {
  message = "Hello ${var.name}${var.excited ? "!" : ""}"
}
