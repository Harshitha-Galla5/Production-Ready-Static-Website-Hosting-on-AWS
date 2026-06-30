resource "aws_wafv2_web_acl" "website_waf" {
  name        = "${var.project_name}-${var.environment}-waf"
  scope       = "CLOUDFRONT"
  description = "WAF for CloudFront Distribution"
  default_action {
    allow {}
  }
  rule {
    name     = "AWSManagedCommonRuleSet"
    priority = 1
    override_action {
      none {}
    }
    statement {
      managed_rule_group_statement {
        vendor_name = "AWS"
        name        = "AWSManagedRulesCommonRuleSet"
      }
    }
    visibility_config {
      cloudwatch_metrics_enabled = true
      metric_name                = "CommonRules"
      sampled_requests_enabled   = true
    }
  }
  visibility_config {

    cloudwatch_metrics_enabled = true

    metric_name = "${var.project_name}-waf"

    sampled_requests_enabled = true

  }

  tags = merge(var.tags, {

    Name = "${var.project_name}-waf"

  })

}