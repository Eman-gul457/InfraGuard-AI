output "bucket_name" {
  description = "Name of the private encrypted S3 bucket."
  value       = aws_s3_bucket.demo_logs.bucket
}

output "security_group_id" {
  description = "ID of the HTTPS-only demo security group."
  value       = aws_security_group.https_only.id
}
