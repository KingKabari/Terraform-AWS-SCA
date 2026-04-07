provider "aws" {
  region     = "us-east-1"
  access_key = "AKIAREOTBQDPVAQQXHZB" 
  secret_key = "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"
}

resource "aws_security_group" "web_sg" {
  name        = "terraform-web-sg"
  description = "Security group for web application server"

  # Allow inbound HTTP on port 80 from anywhere (0.0.0.0/0)
  ingress {
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  # Allow inbound SSH on port 22 ONLY from a specific range
  ingress {
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["10.0.0.0/24"] 
  }

  # Allow all outbound traffic 
  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "terraform-web-sg"
  }
}
