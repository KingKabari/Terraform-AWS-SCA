provider "aws" {
  region = "us-east-1"
}

data "aws_ami" "latest_amazon_linux" {
  most_recent = true
  owners      = ["amazon"]

  filter {
    name   = "name"
    values = ["amzn2-ami-hvm-*-x86_64-gp2"]
  }
}

data "aws_vpc" "existing_vpc" {
  filter {
    name   = "tag:Name"
    values = ["terraform-vpc"]  
  }
}

data "aws_subnet" "public_subnet" {
  filter {
    name   = "tag:Name"
    values = ["terraform-public-subnet"] 
  }
}

data "aws_security_group" "web_sg" {
  filter {
    name   = "group-name"
    values = ["terraform-web-sg"]  
  }
}

resource "aws_instance" "app_instance" {
  ami           = data.aws_ami.latest_amazon_linux.id
  instance_type = "t3.micro"

  subnet_id = data.aws_subnet.public_subnet.id

  vpc_security_group_ids = [
    data.aws_security_group.web_sg.id
  ]

  associate_public_ip_address = true

  tags = {
    Name = "terraform-app-instance"
  }
}

output "instance_public_ip" {
  value = aws_instance.app_instance.public_ip
}