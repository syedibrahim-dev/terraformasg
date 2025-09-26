variable "vpc_id" {
  description = "The VPC ID to deploy the scalable web resources into."
  type        = string
}

variable "public_subnet_ids" {
  description = "The list of public subnet IDs for the ALB and ASG."
  type        = list(string)
}

variable "ami_id" {
  description = "The AMI ID for the EC2 instances."
  type        = string
}

variable "instance_type" {
  description = "The instance type for the EC2 instances."
  type        = string
}

variable "key_name" {
  description = "The key pair name for SSH access to instances."
  type        = string
}

variable "min_size" {
  description = "The minimum number of instances in the Auto Scaling Group."
  type        = number
  default     = 3
}

variable "max_size" {
  description = "The maximum number of instances in the Auto Scaling Group."
  type        = number
  default     = 6
}

variable "desired_capacity" {
  description = "The desired number of instances at launch."
  type        = number
  default     = 3
}

variable "web_ssh_access_cidrs" {
  description = "List of CIDR blocks that are allowed to SSH into the web instances."
  type        = list(string)
  default     = []
}

variable "web_instance_ingress_rules" {
  description = "Ingress rules for the web instances."
  type = list(object({
    from_port       = number
    to_port         = number
    protocol        = string
    cidr_blocks     = list(string)
    security_groups = optional(list(string))
    description     = optional(string)
  }))
  default = []
}

variable "web_instance_egress_rules" {
  description = "Egress rules for the web instances."
  type = list(object({
    from_port       = number
    to_port         = number
    protocol        = string
    cidr_blocks     = list(string)
    security_groups = optional(list(string))
    description     = optional(string)
  }))
  default = []
}

variable "alb_ingress_rules" {
  description = "Ingress rules for the Application Load Balancer."
  type = list(object({
    from_port       = number
    to_port         = number
    protocol        = string
    cidr_blocks     = list(string)
    security_groups = optional(list(string))
    description     = optional(string)
  }))
  default = []
}

variable "alb_egress_rules" {
  description = "Egress rules for the Application Load Balancer."
  type = list(object({
    from_port       = number
    to_port         = number
    protocol        = string
    cidr_blocks     = list(string)
    security_groups = optional(list(string))
    description     = optional(string)
  }))
  default = []
}

variable "web_sg_name" {
  description = "The name for the web instance security group."
  type        = string
}

variable "alb_sg_name" {
  description = "The name for the ALB security group."
  type        = string
}

variable "alb_name" {
  description = "The name for the ALB."
  type        = string
}

variable "tg_name" {
  description = "The name for the target group."
  type        = string
}

variable "launch_template_name_prefix" {
  description = "The name prefix for the launch template."
  type        = string
}

variable "asg_name" {
  description = "The name for the Auto Scaling Group."
  type        = string
}

variable "asg_instance_name" {
  description = "The Name tag for ASG instances."
  type        = string
}

variable "web_sg_tags" {
  description = "Tags for the web instance security group."
  type        = map(string)
  default     = {}
}

variable "alb_sg_tags" {
  description = "Tags for the ALB security group."
  type        = map(string)
  default     = {}
}

variable "alb_tags" {
  description = "Tags for the ALB."
  type        = map(string)
  default     = {}
}

variable "tg_tags" {
  description = "Tags for the target group."
  type        = map(string)
  default     = {}
}
variable "web_instance_sg_id" {
  description = "Security group ID for web instances"
  type        = string
}

variable "alb_sg_id" {
  description = "Security group ID for ALB"
  type        = string
}
