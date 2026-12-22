variable "region" {
  type    = string
  default = ""
}
variable "instance_ami" {
  description = "AMI ID for EC2 instances"
  type        = string
  default     = ""
}
variable "instance_type" {
  type    = string
  default = ""
}