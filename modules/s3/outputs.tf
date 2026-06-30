output "bucket_id" {
  description = "Bucket ID"
  value       = aws_s3_bucket.static_website.id
}

output "bucket_arn" {
  description = "Bucket ARN"
  value       = aws_s3_bucket.static_website.arn
}

output "bucket_name" {
  description = "Bucket Name"
  value       = aws_s3_bucket.static_website.bucket
}

output "bucket_regional_domain_name" {
  description = "Regional domain name"
  value       = aws_s3_bucket.static_website.bucket_regional_domain_name
}