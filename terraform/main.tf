provider "aws" {
  region = "ap-south-1"
}

# Security Group
resource "aws_security_group" "bayer_sg" {
  name        = "bayer-sg"
  description = "Allow HTTP and SSH"

  ingress {
    description = "HTTP"
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    description = "SSH"
    from_port   = 22
    to_port     = 22
    protocol    = "ssh"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
}

# EC2 Instance
resource "aws_instance" "bayer_ec2" {
  ami           = "ami-0a0f1259dd1c90938" # Ubuntu 22.04 (ap-south-1)
  instance_type = "t2.micro"
  key_name      = "mum_ubuntu"   # Your AWS key pair name

  vpc_security_group_ids = [aws_security_group.bayer_sg.id]

  user_data = <<-EOF
              #!/bin/bash
              apt-get update -y
              apt-get install -y docker.io
              systemctl start docker
              systemctl enable docker
              usermod -aG docker ubuntu
              docker run -d -p 80:5000 sandeepgompa01/bayer-app:1.0.0
              EOF

  tags = {
    Name = "bayer-hackathon"
  }
}

# Output Public IP
output "public_ip" {
  value = aws_instance.bayer_ec2.public_ip
}

