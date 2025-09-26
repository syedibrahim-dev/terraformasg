#
# Creates a Security Group with dynamic ingress and egress rules
#
resource "aws_security_group" "main" {
  name        = var.name
  description = var.description
  vpc_id      = var.vpc_id

  # Dynamic block for ingress rules
  dynamic "ingress" {
    for_each = var.ingress_rules
    content {
      from_port       = ingress.value.from_port
      to_port         = ingress.value.to_port
      protocol        = ingress.value.protocol
      cidr_blocks     = ingress.value.cidr_blocks
      security_groups = lookup(ingress.value, "security_groups", var.allowed_sg_ids)
      description     = try(ingress.value.description, null)
    }
  }

  # Dynamic block for egress rules
  dynamic "egress" {
    for_each = var.egress_rules
    content {
      from_port       = egress.value.from_port
      to_port         = egress.value.to_port
      protocol        = egress.value.protocol
      cidr_blocks     = egress.value.cidr_blocks
      security_groups = try(egress.value.security_groups, null)
      description     = try(egress.value.description, null)
    }
  }

  tags = var.tags
}
resource "aws_security_group_rule" "allowed_sg_ingress" {
  for_each = {
    for idx, sg_id in var.allowed_sg_ids : idx => sg_id
  }

  type                     = "ingress"
  from_port                = 80
  to_port                  = 80
  protocol                 = "tcp"
  source_security_group_id = each.value
  security_group_id        = aws_security_group.main.id
}
