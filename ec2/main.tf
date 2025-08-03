resource "aws_instance" "this" {
  ami                         = var.ami
  instance_type               = var.instance_type
  subnet_id                   = var.subnet_id
  security_groups             = var.security_groups
  associate_public_ip_address = var.associate_public_ip_address
  key_name                    = var.key_name

    # 불필요한 IP 변경에 따른 재생성을 방지하기 위해 IP 변경 무시
  lifecycle {
    ignore_changes = [
      private_ip,
      security_groups,
      vpc_security_group_ids
    ]
  }
  
  tags = {
    Name = var.ec2_name
  }
}