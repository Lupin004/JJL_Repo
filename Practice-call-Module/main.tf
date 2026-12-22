module "Dev" {
    source = "../Practice-Module"

    region = "us-east-1"
    instance_ami = "ami-03bb220679d2049ac"
    instance_type = "t2.medium"
}