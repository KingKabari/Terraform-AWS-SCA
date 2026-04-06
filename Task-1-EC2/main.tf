provider "aws" {
  region = "us-east-1"
  access_key = "AKIAREOTBQDPVAQQXHZB"
  secret_key = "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"
}

data "aws_ami" "latest_amazon_linux" {
  most_recent = true
  owners      = ["amazon"]
  filter {
    name   = "name"
    values = ["al2023-ami-2023*-x86_64"]
  }
}

resource "aws_instance" "web_server" {
  ami           = data.aws_ami.latest_amazon_linux.id
  instance_type = "t3.micro"
  availability_zone = "us-east-1a"

  tags = {
    Name        = "terraform-web-server"
    Environment = "dev"
    StudentName = "Kabari"
  }
}
