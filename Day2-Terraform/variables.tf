variable "cidr" {
  description = "cidr for vpc"
  default = "10.0.0.0/16"
  type = string
}

variable "name" {
description = "name of the vpc"
  default = "kona_vpc"
  type = string
}

variable "aws_subnet" {
    description = "pvt subnet of kona_vpc"
  default = "10.0.0.0/24"
  type = string
}