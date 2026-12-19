data "aws_subnet" "lab" {
  id = var.subnet_id
}

resource "aws_security_group" "web" {
  name_prefix = "lab03-web-"
  description = "Security group for my web server"
  vpc_id      = data.aws_subnet.lab.vpc_id

  tags = {
    Name = "Web Server security group"
  }
}

resource "aws_vpc_security_group_ingress_rule" "http" {
  count = var.enable_http ? 1 : 0

  security_group_id = aws_security_group.web.id
  cidr_ipv4         = var.http_cidr
  ip_protocol       = "tcp"
  from_port         = 80
  to_port           = 80
  description       = "HTTP access"
}

resource "aws_vpc_security_group_egress_rule" "outbound" {
  security_group_id = aws_security_group.web.id
  cidr_ipv4         = "0.0.0.0/0"
  ip_protocol       = "-1"
  description       = "Outbound traffic"
}

resource "aws_instance" "web" {
  ami                         = var.ami_id
  instance_type               = var.instance_type
  subnet_id                   = var.subnet_id
  associate_public_ip_address = true
  vpc_security_group_ids      = [aws_security_group.web.id]

  disable_api_termination     = var.termination_protection
  monitoring                  = false
  user_data                   = file("${path.module}/../scripts/user-data.sh")
  user_data_replace_on_change = false

  metadata_options {
    http_endpoint = "enabled"
    http_tokens   = "required"
  }

  root_block_device {
    volume_type           = "gp3"
    volume_size           = var.volume_size
    encrypted             = true
    delete_on_termination = true
  }

  tags = {
    Name = var.instance_name
  }

  depends_on = [
    aws_vpc_security_group_egress_rule.outbound
  ]
}
