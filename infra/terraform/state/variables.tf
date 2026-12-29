variable "aws_region" {
  description = "AWS region for the state bucket"
  type        = string
}

variable "state_bucket_name" {
  description = "Globally unique name for the state bucket"
  type        = string
}