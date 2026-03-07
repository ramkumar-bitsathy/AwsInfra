aws_region = "us-east-1"
environment = "production"

# Launch Template Configuration
launch_template_name        = "my-app-launch-template"
launch_template_name_prefix = "lt-"
ami_id                      = "ami-0c55b159cbfafe1f0" # Ubuntu 22.04 LTS (us-east-1) - Replace with your desired AMI
instance_type               = "t3.micro"
associate_public_ip_address = false
security_group_ids          = []  # Add your security group IDs here
user_data                   = ""  # Add your user data script here
enable_monitoring           = false
metadata_http_endpoint      = "enabled"
metadata_http_tokens        = "required"
metadata_http_put_response_hop_limit = 1

common_tags = {
  Project     = "AwsInfra"
  Environment = "production"
  ManagedBy   = "Terraform"
}
