aws_profile = "default"
aws_region  = "us-east-1"

networking_config = {
  vpc_cidr             = "10.0.0.0/16"
  public_subnets       = ["10.0.1.0/24", "10.0.2.0/24"]
  private_subnets      = ["10.0.101.0/24", "10.0.102.0/24"]
  availability_zones   = ["us-east-1a", "us-east-1b"]
  enable_dns_support   = true
  enable_dns_hostnames = true

  vpc_tags = {
    Name = "scalable-web-vpc"
  }

  igw_tags = {
    Name = "scalable-web-igw"
  }

  public_subnet_tags = {
    Environment = "dev"
    Tier        = "public"
  }

  private_subnet_tags = {
    Environment = "dev"
    Tier        = "private"
  }
}

web_config = {
  ami_id                      = "ami-0c02fb55956c7d316"
  instance_type               = "t2.micro"
  key_name                    = "ibrahims-keypair"
  web_sg_name                 = "web-instance-sg"
  alb_sg_name                 = "alb-sg"
  alb_name                    = "web-alb"
  tg_name                     = "web-tg"
  launch_template_name_prefix = "web-asg-lt-"
  asg_name                    = "web-asg"
  asg_instance_name           = "web-asg-instance"
  web_sg_tags = {
    Name = "web-instance-sg"
  }
  alb_sg_tags = {
    Name = "alb-sg"
  }
  alb_tags = {
    Name = "web-alb"
  }
  tg_tags = {
    Name = "web-tg"
  }
  # Web Instance SG ingress
  web_instance_ingress_rules = [
    {
      from_port   = 80
      to_port     = 80
      protocol    = "tcp"
      description = "Allow HTTP from ALB SG"
    },
    {
      from_port   = 22
      to_port     = 22
      protocol    = "tcp"
      cidr_blocks = ["154.192.59.47/32"]
      description = "Allow SSH from specific IPs"
    }
  ]


  # Web Instance SG egress
  web_instance_egress_rules = [
    {
      from_port   = 0
      to_port     = 0
      protocol    = "-1"
      cidr_blocks = ["0.0.0.0/0"]
    }
  ]

  # ALB SG ingress
  alb_ingress_rules = [
    {
      from_port   = 80
      to_port     = 80
      protocol    = "tcp"
      cidr_blocks = ["0.0.0.0/0"]
      description = "Allow HTTP from anywhere"
    }
  ]

  # ALB SG egress
  alb_egress_rules = [
    {
      from_port   = 0
      to_port     = 0
      protocol    = "-1"
      cidr_blocks = ["0.0.0.0/0"]
    }
  ]
}

asg_min_size         = 3
asg_max_size         = 6
asg_desired_capacity = 3