data "archive_file" "lambda"{
    type = "zip"
    source_file = "${path.module}/lambda_function.py"
    output_path = "${path.module}/lambda.zip"
}

resource "aws_lambda_function" "ec2"{
    function_name = "${local.common_name}-ec2-automation"

    filename = data.archive_file.lambda.output_path
    source_code_hash = data.archive_file.lambda.output_base64sha256

    role = aws_iam_role.lambda.arn 
    handler = "lambda_function.lambda_handler"
    runtime = "python3.12"

    timeout = 30 
    memory_size = 128 

    environment {
        variables = {
            INSTANCE_ID = aws_instance.workstation.id
        }
    }

    depends_on = [
        aws_iam_role_policy.lambda_ec2, 
        aws_iam_role_policy_attachment.lambda_logs, 
        aws_cloudwatch_log_group.lambda 
    ]

    tags = var.common_tags
}