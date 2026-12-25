variable "name" {
  description = "Prefix for all names, for example shop-dev."
  type        = string
}

variable "vpc_id" {
  description = "VPC the worker runs in."
  type        = string
}

variable "subnet_ids" {
  description = "Subnets the worker runs in."
  type        = list(string)
}

variable "memory" {
  description = "Memory of the worker in MB."
  type        = number
  default     = 128
}

variable "timeout" {
  description = "Seconds the worker may run."
  type        = number
  default     = 10
}

variable "log_days" {
  description = "Days to keep the logs."
  type        = number
  default     = 7
}
