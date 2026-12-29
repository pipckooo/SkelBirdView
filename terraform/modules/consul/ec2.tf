resource "aws_instance" "consul" {
  count = var.consul_instances_count

  ami = var.consul_ami

  instance_type = var.consul_instance_type

  subnet_id = var.consul_subnet_id

  iam_instance_profile = aws_iam_instance_profile.consul-profile.id

  vpc_security_group_ids = [
    aws_security_group.consul-sg.id
  ]

  tags = {
    Name      = var.consul_name
    ManagedBy = "Terraform"
    machine_purpose = "consul-server"
    environment = var.environment
    application = var.application_name
  }
}