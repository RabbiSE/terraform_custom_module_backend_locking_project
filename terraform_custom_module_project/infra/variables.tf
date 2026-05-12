# variables
variable "ami" {
  #default = "ami-05d62b9bc5a6ca605"
  description = "ami"
  type    = string
}

variable "volume_size" {
  #default = 10
  description = "volume_size"
  type    = number
}

variable "env" {
  #default = "prod"
  description = "env"
  type    = string
}

variable "instance_count" {
  #default = 2
  description = "instance_count"
  type    = number
}

variable "instance_type" {
  #default = "t3.micro"
  description = "instance_type"
  type    = string
}

variable "hash_key" {
  #default = "StudentID"
  description = "hash_key"
  type    = string
}