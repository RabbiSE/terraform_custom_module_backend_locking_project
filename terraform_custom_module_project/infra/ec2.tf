# key_pair
resource "aws_key_pair" "ec2_key" {
  key_name   = "${var.env}-ec2-key"
  public_key = file("${path.module}/ec2-key.pub") # ec2-key, ec2-key.pub under infra
  #public_key = file("ec2-key.pub") # ec2-key, ec2-key.pub under root
  
  tags = {
    Name = "${var.env}-ec2-key"
    Environment = var.env
  }
}

# vpc 
resource "aws_default_vpc" "vpc" {
  tags = {
    Name = "Default VPC"
  }
}

# security group
resource "aws_security_group" "security_group" {
  name        = "${var.env}security-group"
  description = "Inbound and outbound traffic defination"
  vpc_id      = aws_default_vpc.vpc.id

  # inbound
  ingress {
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
    description = "SSH"
  }

  ingress {
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
    description = "HTTP"
  }

  ingress {
    from_port   = 443
    to_port     = 443
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
    description = "HTTPS"
  }

  # outbound
  egress {
    from_port   = 0
    to_port     = 0
    protocol    = -1
    cidr_blocks = ["0.0.0.0/0"]
    description = "ALL"
  }

  tags = {
    Name = "${var.env}-security-group"
    Environment = var.env
  }
}

# ec2 instance
resource "aws_instance" "vm" {
  count = var.instance_count
  depends_on      = [aws_key_pair.ec2_key, aws_security_group.security_group]
  key_name        = aws_key_pair.ec2_key.key_name
  security_groups = [aws_security_group.security_group.name]
  instance_type   = var.instance_type
  ami             = var.ami
  user_data       = file("${path.module}/nginx.sh") # nginx.sh under infra
  #user_data       = file("nginx.sh") # nginx.sh under root

  root_block_device {
    volume_size = var.env == "prod" ? 20 : var.volume_size
    volume_type = "gp3"
  }

  tags = {
    Name = "${var.env}-vm"
    Environment = var.env
  }
}