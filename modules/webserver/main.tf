resource "aws_security_group" "my-app-sg" {
  name = "my-app-sg"
  vpc_id = var.vpc_id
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
    values = [var.image_name]
  }

  filter {
    name = "virtualization-type"
    values = ["hvm"]
  }
}

  resource "aws_key_pair" "ssh_key" {
  key_name   = "my-key"
  public_key = file(var.public_key_location)
}

resource "aws_instance" "my-app-server" {
  ami = data.aws_ami.amazon_latest_linux_image.id
  instance_type = var.instance_type

  subnet_id = var.subnet_id
  vpc_security_group_ids = [aws_security_group.my-app-sg.id]
  availability_zone = var.avail_zone
  
  associate_public_ip_address = true
  key_name = aws_key_pair.ssh_key.key_name

user_data = file("${path.module}/script.sh")

user_data_replace_on_change = true


  tags = {
    Name = "${var.env_prefix}-server"
      }
  }

  