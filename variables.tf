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