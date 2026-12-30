output "ec2_instance_id"{
    value = aws_instance.workstation.id 
}

output "lambda_function_name"{
    value = aws_lambda_function.ec2.function_name
}

output "cloudwatch_log_group"{
    value = aws_cloudwatch_log_group.lambda.name    
}
