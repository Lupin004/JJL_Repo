
variable "vpc_cidr" {
  description = "CIDR block for VPC"
  type        = string
  default     = "10.0.0.0/16"
}

variable "public_subnet_cidr" {
  description = "CIDR block for public subnet"
  type        = string
  default     = "10.0.0.0/24"
}

variable "private_subnet_cidr" {
  description = "CIDR block for private subnet"
  type        = string
  default     = "10.0.1.0/24"
}

variable "az_1" {
  type    = string
  default = "us-east-1a"
}

variable "az_2" {
  type    = string
  default = "us-east-1b"
}

variable "vpc_name" {
  type    = string
  default = "dev-vpc"
}

variable "public_subnet_name" {
  type    = string
  default = "dev-subnet-public"
}

variable "private_subnet_name" {
  type    = string
  default = "dev-subnet-private"
}

variable "nat_gateway_name" {
  type    = string
  default = "dev-nat-gateway"
}

variable "instance_ami" {
  description = "AMI ID for EC2 instances"
  type        = string
  default     = "ami-077b05da33b42e8ba"
}

variable "instance_type" {
  type    = string
  default = "t3.micro"
}

variable "ssh_port" {
  type    = number
  default = 22
}

variable "http_port" {
  type    = number
  default = 80
}

variable "allowed_cidr" {
  type    = list(string)
  default = ["0.0.0.0/0"]
}

variable "sg_name" {
  type    = string
  default = "custom-sg"
}

variable "sg_description" {
  type    = string
  default = "Allow SSH and HTTP"
}
