# Consul security group


resource "aws_vpc_security_group_ingress_rule" "consul" {

  security_group_id = aws_security_group.consul-sg.id
  cidr_ipv4 = var.consul_cidr_ipv4
  from_port = 8500
  to_port   = 8500

  ip_protocol = "tcp"
}

resource "aws_vpc_security_group_ingress_rule" "consul-cluster" {
  for_each = {
    rpc     = {port = 8300, protocol = "tcp"},
    lan_tcp = {port = 8301, protocol = "tcp"},
    lan_udp = {port = 8301, protocol = "udp"},
  }

  security_group_id = aws_security_group.consul-sg.id
  referenced_security_group_id = aws_security_group.consul-sg.id
  from_port = each.value.port
  to_port   = each.value.port
  ip_protocol = each.value.protocol

}

resource "aws_security_group" "consul-sg" {
  name   = "consul-sg"
  vpc_id = var.vpc_id
}

resource "aws_vpc_security_group_ingress_rule" "consul-from-clients" {
  for_each = {
    rpc     = { port = 8300, protocol = "tcp" }
    lan_tcp = { port = 8301, protocol = "tcp" }
    lan_udp = { port = 8301, protocol = "udp" }
  }

  security_group_id = aws_security_group.consul-sg.id
  cidr_ipv4         = data.aws_vpc.consul.cidr_block
  from_port         = each.value.port
  to_port           = each.value.port
  ip_protocol       = each.value.protocol
}

resource "aws_vpc_security_group_ingress_rule" "consul-ssh" {
  security_group_id = aws_security_group.consul-sg.id

  cidr_ipv4 = var.consul_cidr_ipv4
  from_port = 22
  to_port = 22

  ip_protocol = "tcp"
}

resource "aws_vpc_security_group_egress_rule" "consul-egress" {
  security_group_id = aws_security_group.consul-sg.id

  cidr_ipv4 = "0.0.0.0/0"

  ip_protocol = "-1"
}