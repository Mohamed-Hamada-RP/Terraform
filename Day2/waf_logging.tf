resource "aws_cloudwatch_log_group" "Hamada_Waf_Logs" {
  provider          = aws.us_east_1
  name              = "aws-waf-logs-Hamada"
  retention_in_days = 30
}


resource "aws_wafv2_web_acl_logging_configuration" "Hamada_Waf_Logging" {
  provider     = aws.us_east_1
  resource_arn = aws_wafv2_web_acl.Hamada_Waf.arn
  log_destination_configs = [
    aws_cloudwatch_log_group.Hamada_Waf_Logs.arn
  ]
}
