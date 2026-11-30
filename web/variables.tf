variable "env" {
  type        = string
  default     = "dev"
  description = "Environment name"
}
variable "instance_type" {
  type        = string
  default     = "t3.micro"
  description = "EC2 size"
  validation {
    condition     = contains(["t2.micro", "t3.micro"], var.instance_type)
    error_message = "Free tier only: t2.micro or t3.micro."
  }
}
