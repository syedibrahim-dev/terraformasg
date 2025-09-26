output "alb_sg_id" {
  description = "The security group ID of the Application Load Balancer."
  value       = module.alb_sg.security_group_id
}

output "web_instance_sg_id" {
  description = "The security group ID for the web instances."
  value       = module.web_instance_sg.security_group_id
}

