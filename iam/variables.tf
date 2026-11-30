variable "region" {
  description = "AWS region."
  type        = string
  default     = "us-east-1"
}

variable "endpoint" {
  description = "API endpoint of the local AWS emulator."
  type        = string
  default     = "http://localhost:5000"
}

variable "app_bucket_name" {
  description = "S3 bucket name."
  type        = string
  default     = "tf-iam-bucket"
}
