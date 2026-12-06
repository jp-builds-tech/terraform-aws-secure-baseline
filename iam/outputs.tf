output "bucket_name" {
  description = "Name of the app data bucket."
  value       = module.app_data.bucket_name
}

output "bucket_arn" {
  description = "ARN of the app data bucket."
  value       = module.app_data.bucket_arn
}

output "role_arn" {
  description = "ARN of the IAM role that can read the app data bucket."
  value       = aws_iam_role.app_reader.arn
}