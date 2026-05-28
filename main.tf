# Security Group
resource "aws_security_group" "ansible_sg" {
  name        = "ansible-security-group"
  description = "Allow SSH and HTTP traffic"

  ingress {
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    from_port   = 80
    to_port     = 80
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
    Name = "Ansible-SG"
  }
}

# 3 Web servers
resource "aws_instance" "web_servers" {
  count                  = 3
  ami                    = "ami-0f61de2873e29e866"
  instance_type          = "t3.micro"
  key_name               = "project-key"
  vpc_security_group_ids = [aws_security_group.ansible_sg.id]

  tags = {
    Name = "Web-Server-${count.index + 1}"
  }
}

# Master ansible server
resource "aws_instance" "ansible_master" {
  ami                    = "ami-0f61de2873e29e866"
  instance_type          = "t3.micro"
  key_name               = "project-key"
  vpc_security_group_ids = [aws_security_group.ansible_sg.id]

  tags = {
    Name = "Ansible-Master"
  }
}