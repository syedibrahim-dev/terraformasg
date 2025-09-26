variable "aws_region" {
  description = "AWS region to deploy into"
  type        = string
}

variable "aws_profile" {
  description = "AWS CLI profile to use"
  type        = string
}

variable "networking_config" {
  description = "Networking configuration for VPC and subnets"
  type = object({
    vpc_cidr             = string
    public_subnets       = list(string)
    private_subnets      = list(string)
    availability_zones   = list(string)
    enable_dns_support   = bool
    enable_dns_hostnames = bool
    vpc_tags             = map(string)
    igw_tags             = map(string)
    public_subnet_tags   = map(string)
    private_subnet_tags  = map(string)
  })
}


variable "web_config" {
  description = "Web server configuration"
  type = object({
    ami_id                      = string
    instance_type               = string
    key_name                    = string
    web_sg_name                 = string
    alb_sg_name                 = string
    alb_name                    = string
    tg_name                     = string
    launch_template_name_prefix = string
    asg_name                    = string
    asg_instance_name           = string
    web_sg_tags                 = map(string)
    alb_sg_tags                 = map(string)
    alb_tags                    = map(string)
    tg_tags                     = map(string)
    web_instance_ingress_rules = list(object({
      from_port       = number
      to_port         = number
      protocol        = string
      cidr_blocks     = optional(list(string))
      security_groups = optional(list(string))
      description     = optional(string)
    }))
    web_instance_egress_rules = list(object({
      from_port       = number
      to_port         = number
      protocol        = string
      cidr_blocks     = optional(list(string))
      security_groups = optional(list(string))
      description     = optional(string)
    }))
    alb_ingress_rules = list(object({
      from_port       = number
      to_port         = number
      protocol        = string
      cidr_blocks     = optional(list(string))
      security_groups = optional(list(string))
      description     = optional(string)
    }))
    alb_egress_rules = list(object({
      from_port       = number
      to_port         = number
      protocol        = string
      cidr_blocks     = optional(list(string))
      security_groups = optional(list(string))
      description     = optional(string)
    }))
  })
}

variable "asg_min_size" {
  description = "Minimum number of instances for the Auto Scaling Group"
  type        = number
  default     = 3
}

variable "asg_max_size" {
  description = "Maximum number of instances for the Auto Scaling Group"
  type        = number
  default     = 6
}

variable "asg_desired_capacity" {
  description = "Desired number of instances for the Auto Scaling Group"
  type        = number
  default     = 3
}