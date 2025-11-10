
variable "project" {
  type     = string
  default  = "static-site-docker"
}

variable "region" {
  type     = string
  default  = "ap-south-1"
}

#network

variable "vpc_cidr" {
  type     = string
  default  = "10.0.1.0/24"
}

variable "public_subnet_cidr" {
  type     = string
  default  = "10.0.1.0/25"
}
variable "private_subnet_cidr" {
  type     = string
  default  = "10.0.1.128/25"
}

variable "az" {
  type     = string 
  default  = "ap-south-1a"
}

variable "private-az" {
  type    = string 
  default = "ap-south-1b"
}

#security

variable "my_ip_cidr" {
  type     = string
}

#compute

variable "instance_type" {
  type     = string
  default  = "t3.micro"
}

#ssh key

variable "key_name" {
  type     = string
  default  = "terraform-docker-key"  #your key-pair name
}
