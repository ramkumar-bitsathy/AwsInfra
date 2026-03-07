variable "launch_template_name" {
  description = "Name of the launch template"
  type        = string
}

variable "launch_template_name_prefix" {
  description = "Name prefix for the launch template"
  type        = string
  default     = "lt-"
}

variable "ami_id" {
  description = "AMI ID for the launch template"
  type        = string
}

variable "search_ami"{
  type = bool
}

variable "ami_search_string"{
  type = string
}


variable "instance_type" {
  description = "Instance type for the launch template"
  type        = string
  default     = "t3.micro"
}

variable "iam_instance_profile_arn" {
  description = "ARN of IAM instance profile"
  type        = string
  default     = ""
}

variable "associate_public_ip_address" {
  description = "Whether to associate a public IP address with instances"
  type        = bool
  default     = false
}

variable "security_group_ids" {
  description = "List of security group IDs"
  type        = list(string)
  default     = []
}

variable "user_data" {
  description = "User data script for instances"
  type        = string
  default     = ""
}

variable "enable_monitoring" {
  description = "Enable detailed CloudWatch monitoring"
  type        = bool
  default     = false
}

variable "metadata_http_endpoint" {
  description = "Enable or disable the HTTP metadata endpoint on instances"
  type        = string
  default     = "enabled"
  validation {
    condition     = contains(["enabled", "disabled"], var.metadata_http_endpoint)
    error_message = "Metadata HTTP endpoint must be 'enabled' or 'disabled'."
  }
}

variable "metadata_http_tokens" {
  description = "Metadata service token requirement (IMDSv2 enforcement)"
  type        = string
  default     = "required"
  validation {
    condition     = contains(["optional", "required"], var.metadata_http_tokens)
    error_message = "Metadata HTTP tokens must be 'optional' or 'required'."
  }
}

variable "metadata_http_put_response_hop_limit" {
  description = "HTTP PUT response hop limit for instance metadata"
  type        = number
  default     = 1
}

variable "common_tags" {
  description = "Common tags to apply to all resources"
  type        = map(string)
  default     = {}
}
