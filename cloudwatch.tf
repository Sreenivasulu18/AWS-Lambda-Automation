## CloudWatch Log Group for Lambda Function 

resource "aws_cloudwatch_log_group" "lambda"{
    name = "/aws/lambda/${local.common_name}-ec2-automation"

    retention_in_days = 7 
    tags = var.common_tags
}

# Cloudwatch Error Alarm 

resource "aws_cloudwatch_metric_alarm" "lambda_erros"{
    alarm_name = "${local.common_name}-lambda-errors"

    namespace = "AWS/Lambda"
    metric_name = "Errors"

    dimensions = {
        FunctionName = aws_lambda_function.ec2.function_name 
    }

    statistic            = "Sum"
    period               = 60 
    evaluation_periods   = 1
    threshold            = 1
    comparison_operator  = "GreaterThanOrEqualToThreshold"

    treat_missing_data = "notBreaching"

    alarm_description = "lambda execution failed"

    alarm_actions = [aws_sns_topic.lambda_alerts.arn]

    tags = var.common_tags 
}