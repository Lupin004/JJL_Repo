resource "aws_instance" "Server" {
  ami                    = var.instance_ami
  instance_type          = var.instance_type
}