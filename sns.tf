resource "aws_sns_topic" "lambda_alerts"{
    name = "${local.common_name}-lambda-alerts"
    tags = var.common_tags 
}

resource "aws_sns_topic_subscription" "email"{
    topic_arn = aws_sns_topic.lambda_alerts.arn 
    protocol = "email"
    endpoint = var.alert_email
}