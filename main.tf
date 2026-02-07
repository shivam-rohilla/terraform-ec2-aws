terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

provider "aws" {
  region = "ap-south-1"
}

resource "aws_security_group" "ssh_access" {
  name        = "terraform-ssh-access"
  description = "Allow SSH access"
  
  ingress {
    description = "SSH from anywhere"
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "terraform-ssh-sg"
  }
}

resource "aws_instance" "terraform_ec2" {
  ami           = "ami-03f4878755434977f"   # Ubuntu 22.04 (ap-south-1)
  instance_type = "t3.micro"
  key_name      = "MYCLAWDBOT"

  vpc_security_group_ids = [
    aws_security_group.ssh_access.id
  ]

  tags = {
    Name = "terraform-ec2-instance"
  }
}

