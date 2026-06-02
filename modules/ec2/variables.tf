variable "ec2_spects" {
  description = "instances paramethers"
  type        = map(string)
}

variable "ingress_port_list" {
  type = list(number)
}

variable "sg_ingress_cdir" {
  description = "CDIR for ingress"
  type        = list(string)
}

variable "subnet_id" {
  type = string
}

variable "vpc_id" {
  type = string
}

variable "key_pairs" {
  type = string
}

