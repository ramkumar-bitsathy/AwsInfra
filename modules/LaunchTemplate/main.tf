resource "aws_launch_template" "main" {
  name_prefix   = var.launch_template_name_prefix
  image_id      = var.search_ami ? data.aws_ami.amazon_linux.id : var.ami_id
  instance_type = var.instance_type

  iam_instance_profile {
    arn = var.iam_instance_profile_arn
  }

  network_interfaces {
    associate_public_ip_address = var.associate_public_ip_address
    security_groups             = var.security_group_ids
    delete_on_termination       = true
  }

  user_data = base64encode(var.user_data)

  monitoring {
    enabled = var.enable_monitoring
  }

  metadata_options {
    http_endpoint               = var.metadata_http_endpoint
    http_tokens                 = var.metadata_http_tokens
    http_put_response_hop_limit = var.metadata_http_put_response_hop_limit
  }

  tag_specifications {
    resource_type = "instance"

    tags = merge(
      var.common_tags,
      {
        Name = var.launch_template_name
      }
    )
  }

  tag_specifications {
    resource_type = "volume"

    tags = var.common_tags
  }

  lifecycle {
    create_before_destroy = true
  }
}


data "aws_ami" "amazon_linux" {
  most_recent = true

  owners = ["amazon"]

  filter {
    name   = "name"
    values = [var.ami_search_string]
  }

  filter {
    name   = "virtualization-type"
    values = ["hvm"]
  }
}
