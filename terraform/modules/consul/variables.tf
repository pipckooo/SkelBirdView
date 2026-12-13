variable "region" {
  type = string
}

variable "consul_ami" {
  type = string
}

variable "consul_instance_type" {
  type = string
}

variable "consul_subnet_id" {
  type = string
}

variable "consul_name" {
  type = string
}

variable "dev_infra_vpc_id" {
  type = string
}

variable "consul_role_name" {
  type = string
}

variable "consul_profile_name" {
  type = string
}

variable "consul_policy_name" {
  type = string
}

variable "environment" {
  type = string
}
variable "application_name" {
  type = string
}
variable "consul_instances_count" {
  type = number
}
variable "consul_cidr_ipv4" {
  type = string
}