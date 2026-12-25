variable "environment" {
  description = "Name of the environment, dev or prod."
  type        = string
}

variable "repository" {
  description = "Repository as GitHub writes it in its tokens."
  type        = string
}
