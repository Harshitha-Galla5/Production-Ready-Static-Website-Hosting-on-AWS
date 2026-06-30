output "cloudfront_url" {
  description = "The URL of the CloudFront distribution"
  value       = module.cloudfront.distribution_domain_name

}

output "bucket_name" {
  description = "The name of the S3 bucket"
  value       = module.s3.bucket_name
}

output "cloudfront_distribution_id" {
  description = "The ID of the CloudFront distribution"
  value       = module.cloudfront.distribution_id
}