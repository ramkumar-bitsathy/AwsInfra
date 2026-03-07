output "launch_template_id" {
  description = "The ID of the launch template"
  value       = aws_launch_template.main.id
}

output "launch_template_arn" {
  description = "The ARN of the launch template"
  value       = aws_launch_template.main.arn
}

output "launch_template_name" {
  description = "The name of the launch template"
  value       = aws_launch_template.main.name
}

output "ami_id" {
  value = data.aws_ami.amazon_linux.id
}