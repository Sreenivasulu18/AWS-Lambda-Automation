# Start EC2 Schedule 

resource "aws_scheduler_schedule" "start_ec2"{
    name = "${local.common_name}-start-ec2"

    schedule_expression = "cron(0 9 * * ? *)" # Start EC2 at 9 AM UTC every day
    schedule_expression_timezone = "Asia/Kolkata" # Set the timezone to IST (Indian Standard Time)

    flexible_time_window {
        mode = "OFF"
    }

    target {
        arn      = aws_lambda_function.ec2.arn 
        role_arn = aws_iam_role.scheduler.arn

        input = jsonencode({
            action = "start"
        })
    }

    depends_on = [
        aws_iam_role_policy.scheduler
    ]
}

# Stop EC2 Schedule 

resource "aws_scheduler_schedule" "stop_ec2"{
    name    = "${local.common_name}-stop-ec2"

    schedule_expression   = "cron(0 18 * * ? *)" # Stop EC2 at 6 PM UTC every day
    schedule_expression_timezone = "Asia/Kolkata" # Set the timezone to IST (Indian Standard Time)

    flexible_time_window {
        mode = "OFF"
    }

    target {
        arn      = aws_lambda_function.ec2.arn 
        role_arn = aws_iam_role.scheduler.arn 

        input = jsonencode({
            action = "stop"
        })
    }

    depends_on = [
        aws_iam_role_policy.scheduler
    ]
}