
import boto3 
import os        # the os module is used to access environment variables.
import logging  # this library hlp us record execution information and errors.

ec2 = boto3.client("ec2")   

logger = logging.getLogger()
logger.setLevel(logging.INFO)

def lambda_handler(event, context):

    instance_id = os.environ["INSTANCE_ID"]
    action = event.get("action")

    try:
        if action == "start":
            ec2.start_instances(
                InstanceIds=[instance_id]
            )
            logger.info(f"EC2 start requested: {instance_id}")

        elif action == "stop":
            ec2.stop_instances(
                InstanceIds=[instance_id]
            )
            logger.info(f"EC2 stop requested: {instance_id}")

        else:
            raise ValueError("Invalid action")

        return {
            "status": "success",
            "action": action,
            "instance_id": instance_id
        }

    except Exception as e:
        logger.exception(f"Error: {e}")
        raise
