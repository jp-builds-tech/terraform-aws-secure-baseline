output "state_bucket" {
  description = "Name of the state bucket."
  value       = aws_s3_bucket.state.id
}
