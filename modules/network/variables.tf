variable "name" {
  description = "Prefix for the names of all network resources."
  type        = string
}

variable "cidr" {
  description = "Address range of the VPC, for example 10.0.0.0/16."
  type        = string

  validation {
    condition     = can(cidrhost(var.cidr, 0))
    error_message = "The cidr must be a valid address range such as 10.0.0.0/16."
  }
}

variable "zones" {
  description = "Availability zones and the number of the subnet in each."
  type        = map(number)
}
