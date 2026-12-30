#### Lambda IAM Role ####

resource "aws_iam_role" "lambda"{
    name = "${local.common_name}-lambda-role"

    assume_role_policy = jsonencode({
        Version = "2012-10-17"
        Statement = [{
            Effect = "Allow"
            Principal = {
                Service = "lambda.amazonaws.com"
            }
            Action = "sts:AssumeRole"
        }]
    })
}

## EC2 Start and Stop Permission IAM Policy ###

resource "aws_iam_role_policy" "lambda_ec2"{
    name = "ec2-start-stop-policy"
    role = aws_iam_role.lambda.id 

    policy = jsonencode({
        Version = "2012-10-17"
        Statement = [{
            Effect = "Allow"
            Action = [
                "ec2:StartInstances",
                "ec2:StopInstances", 
                "ec2:DescribeInstances"
            ]
            Resource = "*"
        }]
    })
}

## Cloudwatch Logs Permission IAM Policy ###

resource "aws_iam_role_policy_attachment" "lambda_logs"{
    role = aws_iam_role.lambda.name
    policy_arn = "arn:aws:iam::aws:policy/service-role/AWSLambdaBasicExecutionRole"
}

## EventBridge Scheduler IAM Role Policy ###

resource "aws_iam_role" "scheduler"{
    name = "${local.common_name}-scheduler-role"

    assume_role_policy = jsonencode({
        Version = "2012-10-17"
        Statement = [{
            Effect = "Allow"
            Principal = {
                Service = "scheduler.amazonaws.com"            
            }
            Action = "sts:AssumeRole"
        }]
    })
}

resource "aws_iam_role_policy" "scheduler"{
    name = "invoke-lambda-policy"
    role = aws_iam_role.scheduler.id 

    policy = jsonencode({
        Version = "2012-10-17"
        Statement = [{
            Effect = "Allow"
            Action = [
                "lambda:InvokeFunction"
            ]
            Resource = aws_lambda_function.ec2.arn
        }]
    })
}