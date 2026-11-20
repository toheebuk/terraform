provider "aws" {
region =  "eu-west-2"
}


resource "aws_vpc" "my-app-vpc" {
  cidr_block = var.vpc_cidr_block
  tags = {
  Name: "${var.env_prefix}-vpc"
  }
}


 module "my-app-subnet" {
  source = "./modules/subnet"
  subnet_cidr_block = var.subnet_cidr_block
  avail_zone = var.avail_zone
  env_prefix =var.env_prefix
  vpc_id = aws_vpc.my-app-vpc.id

 }

 module "my-app-server" {
   source = "./modules/webserver"
   env_prefix = var.env_prefix
   avail_zone = var.avail_zone
   my-ip = var.my-ip 
   instance_type = var.instance_type
   public_key_location = var.public_key_location
   vpc_id = aws_vpc.my-app-vpc.id
   image_name = var.image_name
   subnet_id =  module.my-app-subnet.subnet.id
 }


