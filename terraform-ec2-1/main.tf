provider "aws" {
  region = "ap-south-1"
}

resource "aws_instance" "my_ec2" {
  ami                    = "ami-03bb6d83c60fc5f7c" # Amazon Linux 2
  instance_type          = "t3.medium"             # ✅ Better for ELK
  key_name               = "devopskey"

  vpc_security_group_ids = [aws_security_group.allow_elk.id] # 🔒 Attach SG

  tags = {
    Name = "ELK-Instance"
  }
}

resource "aws_security_group" "allow_elk" {
  name        = "allow-elk"
  description = "Allow ELK & SSH ports"
  vpc_id      = data.aws_vpc.default.id

  ingress {
    description = "SSH"
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    description = "Kibana (5601)"
    from_port   = 5601
    to_port     = 5601
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    description = "Logstash input (5044)"
    from_port   = 5044
    to_port     = 5044
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    description = "Elasticsearch (9200)"
    from_port   = 9200
    to_port     = 9200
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

data "aws_vpc" "default" {
  default = true
}
