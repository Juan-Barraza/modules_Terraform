variable "virginia_vpc" {
  type = object({
    name  = string,
    env   = string,
    owner = string,
    cidr  = string,
  })
}

variable "subnets_virginia" {
  description = "List subnets"
  type        = list(string)
}


variable "route_table_cidr" {
  type = string
}

variable "region_provider" {
  type = string
}

variable "ec2_spects" {
  description = "instances paramethers"
  type = map(string)
}

variable "ingress_port_list" {
  type = list(number)
}

variable "sg_ingress_cdir" {
  description = "CDIR for ingress"
  type = list(string)
}