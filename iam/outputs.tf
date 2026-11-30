output "bucket_name" {
  description = "Name of the app data bucket."
  value       = aws_s3_bucket.app_data.bucket
}

output "bucket_arn" {
  description = "ARN of the app data bucket."
  value       = aws_s3_bucket.app_data.arn
}

output "role_arn" {
  description = "ARN of the IAM role that can read the app data bucket."
  value       = aws_iam_role.app_reader.arn
}