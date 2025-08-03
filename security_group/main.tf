resource "aws_security_group" "this" {
  name        = var.name
  description = var.description
  vpc_id      = var.vpc_id

  tags        = var.tags
}

resource "aws_security_group_rule" "ingress" {
  count                    = length(var.ingress_rules)
  type                     = "ingress"
  from_port                = var.ingress_rules[count.index].from_port
  to_port                  = var.ingress_rules[count.index].to_port
  protocol                 = var.ingress_rules[count.index].protocol
  security_group_id        = aws_security_group.this.id

  # cidr_blocks가 설정된 경우 cidr_blocks를 사용, 그렇지 않으면 source_security_group_id 사용
  cidr_blocks              = var.ingress_rules[count.index].cidr_blocks != [] ? var.ingress_rules[count.index].cidr_blocks : null
  source_security_group_id = var.ingress_rules[count.index].cidr_blocks == [] ? var.ingress_rules[count.index].source_security_group_id : null
  description              = var.ingress_rules[count.index].description
}

resource "aws_security_group_rule" "egress" {
  count             = length(var.egress_rules)
  type              = "egress"
  from_port         = var.egress_rules[count.index].from_port
  to_port           = var.egress_rules[count.index].to_port
  protocol          = var.egress_rules[count.index].protocol
  cidr_blocks       = var.egress_rules[count.index].cidr_blocks
  security_group_id = aws_security_group.this.id
  description       = var.egress_rules[count.index].description
}