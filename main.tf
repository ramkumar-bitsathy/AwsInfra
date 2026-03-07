terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}
provider "aws" {
  region = var.aws_region
}

# Launch Template Module
module "launch_template" {
  source = "./modules/LaunchTemplate"

  launch_template_name                    = var.launch_template_name
  launch_template_name_prefix             = var.launch_template_name_prefix
  ami_id                                  = var.ami_id
  search_ami                              = var.search_ami
  ami_search_string                       = var.ami_search_string
  instance_type                           = var.instance_type
  iam_instance_profile_arn                = var.iam_instance_profile_arn
  associate_public_ip_address             = var.associate_public_ip_address
  security_group_ids                      = var.security_group_ids
  user_data                               = var.user_data
  enable_monitoring                       = var.enable_monitoring
  metadata_http_endpoint                  = var.metadata_http_endpoint
  metadata_http_tokens                    = var.metadata_http_tokens
  metadata_http_put_response_hop_limit    = var.metadata_http_put_response_hop_limit
  common_tags                             = var.common_tags
}