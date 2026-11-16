provider "aws" {
region =  "eu-west-2"
}

variable vpc_cidr_block{}
variable subnet_cidr_block{}
variable avail_zone{}
variable env_prefix{}
variable my-ip {}
variable instance_type {}
variable public_key_location {}


resource "aws_vpc" "my-app-vpc" {
  cidr_block = var.vpc_cidr_block
  tags = {
  Name: "${var.env_prefix}-vpc"
  }
}

resource "aws_subnet" "my-app-subnet-1" {
  vpc_id = aws_vpc.my-app-vpc.id
  cidr_block = var.subnet_cidr_block
  availability_zone = var.avail_zone
  tags = {
    Name: "${var.env_prefix}-subnet-1"
  }
}

resource "aws_route_table" "my-app-route-table"{
  vpc_id = aws_vpc.my-app-vpc.id
  route {
     cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.my-app-igw.id
  }
  tags = {
    name = "${var.env_prefix}-rtb"
  }
}

resource "aws_internet_gateway" "my-app-igw"{
   vpc_id = aws_vpc.my-app-vpc.id
}
resource "aws_route_table_association" "a-rtb-subnet" {
  subnet_id      = aws_subnet.my-app-subnet-1.id
  route_table_id = aws_route_table.my-app-route-table.id
}

resource "aws_security_group" "my-app-sg" {
  name = "my-app-sg"
  vpc_id = aws_vpc.my-app-vpc.id
  ingress {
    from_port = 22
    to_port = 22
    protocol = "TCP"
    cidr_blocks = [var.my-ip]
  }
  ingress {
    from_port = 8080
    to_port = 8080
    protocol = "TCP"
    cidr_blocks = ["0.0.0.0/0"]
}
egress {
  from_port = 0
  to_port = 0
  protocol = "-1"
  cidr_blocks = ["0.0.0.0/0"]
  prefix_list_ids = []
}
  tags = {
  name = "${var.env_prefix}-sg"
  }
}
data "aws_ami" "amazon_latest_linux_image" {
  most_recent = true
 owners = ["amazon"]

  filter {
    name   = "name"
    values = ["al2023-ami-*-kernel-6.18-x86_64"]
  }

  filter {
    name = "virtualization-type"
    values = ["hvm"]
  }
}

    output  "aws_ami_id" {
 value = data.aws_ami.amazon_latest_linux_image.id 
}
output "ec2_public_ip" {
  value = aws_instance.my_app_server.public_ip
}

resource "aws_key_pair" "ssh_key" {
  key_name   = "my-key"
  public_key = file(var.public_key_location)
}

resource "aws_instance" "my_app_server" {
  ami = data.aws_ami.amazon_latest_linux_image.id 
  instance_type = var.instance_type


 
  subnet_id = aws_subnet.my-app-subnet-1.id
  vpc_security_group_ids = [aws_security_group.my-app-sg.id]
  availability_zone = var.avail_zone
  
  associate_public_ip_address = true
  key_name = aws_key_pair.ssh_key.key_name

user_data = file("script.sh")

user_data_replace_on_change = true


  tags = {
    name = "${var.env_prefix}-server"
      }
  }

  