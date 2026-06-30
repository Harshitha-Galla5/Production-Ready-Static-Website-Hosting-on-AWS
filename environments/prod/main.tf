module "s3" {
  source       = "../../modules/s3"
  bucket_name  = var.bucket_name
  project_name = var.project_name
  environment  = var.environment
  tags         = local.common_tags
}

module "waf" {
  source = "../../modules/waf"
  providers = {
    aws = aws.virginia
  }
  project_name = var.project_name
  environment  = var.environment
  tags         = local.common_tags
}

module "cloudfront" {
  source                      = "../../modules/cloudfront"
  project_name                = var.project_name
  environment                 = var.environment
  bucket_name                 = module.s3.bucket_name
  bucket_regional_domain_name = module.s3.bucket_regional_domain_name
  waf_web_acl_arn             = module.waf.web_acl_arn
  tags                        = local.common_tags
}

resource "aws_s3_bucket_policy" "cloudfront_access" {
  bucket = module.s3.bucket_name
  policy = data.aws_iam_policy_document.cloudfront_access.json
}

