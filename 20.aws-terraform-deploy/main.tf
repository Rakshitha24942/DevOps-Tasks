provider "aws" {
  region     = "ap-south-1"
  access_key = "<YOUR_ACCESS_KEY>"
  secret_key = "<YOUR_SECRET_KEY>"
}

resource "aws_instance" "my_ec2" {
  ami                    = "ami-0f5ee92e2d63afc18" # Ubuntu 22.04 - Mumbai
  instance_type          = "t2.micro"
  key_name               = "<YOUR_KEY_PAIR_NAME>"
  associate_public_ip_address = true

  user_data = <<-EOF
              #!/bin/bash
              sudo apt update
              sudo apt install -y nginx
              echo "<h1>Terraform Deployed This Web Server on AWS!</h1>" > /var/www/html/index.html
              sudo systemctl start nginx
              EOF

  tags = {
    Name = "Terraform-Web-Server"
  }

  vpc_security_group_ids = [aws_security_group.my_sg.id]
}

resource "aws_security_group" "my_sg" {
  name        = "terraform-sg"
  description = "Allow SSH and HTTP"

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
}
