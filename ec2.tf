# ==========================================
# DATA SOURCE: LATEST AMAZON LINUX 2023 AMI
# ==========================================
data "aws_ami" "amazon_linux_2023" {
  most_recent = true
  owners      = ["amazon"]

  filter {
    name   = "name"
    values = ["al2023-ami-2023.*-x86_64"]
  }

  filter {
    name   = "virtualization-type"
    values = ["hvm"]
  }
}

# ==========================================
# SECURITY GROUPS (ALLOW SSH & ICMP PING)
# ==========================================
resource "aws_security_group" "sg_vpc1" {
  name        = "vpc1-test-sg"
  description = "Allow SSH and ICMP from VPC-2"
  vpc_id      = aws_vpc.vpc1.id

  ingress {
    description = "SSH access"
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    description = "Allow Ping (ICMP) from VPC-2"
    from_port   = -1
    to_port     = -1
    protocol    = "icmp"
    cidr_blocks = [var.vpc2_cidr]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "SG-VPC1"
  }
}

resource "aws_security_group" "sg_vpc2" {
  name        = "vpc2-test-sg"
  description = "Allow SSH and ICMP from VPC-1"
  vpc_id      = aws_vpc.vpc2.id

  ingress {
    description = "SSH access"
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    description = "Allow Ping (ICMP) from VPC-1"
    from_port   = -1
    to_port     = -1
    protocol    = "icmp"
    cidr_blocks = [var.vpc1_cidr]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "SG-VPC2"
  }
}

# ==========================================
# EC2 INSTANCES IN BOTH VPCS
# ==========================================
resource "aws_instance" "ec2_vpc1" {
  ami                         = data.aws_ami.amazon_linux_2023.id
  instance_type               = "t3.micro"
  subnet_id                   = aws_subnet.subnet1.id
  vpc_security_group_ids      = [aws_security_group.sg_vpc1.id]
  associate_public_ip_address = true

  tags = {
    Name = "EC2-VPC1-Test"
  }
}

resource "aws_instance" "ec2_vpc2" {
  ami                         = data.aws_ami.amazon_linux_2023.id
  instance_type               = "t3.micro"
  subnet_id                   = aws_subnet.subnet2.id
  vpc_security_group_ids      = [aws_security_group.sg_vpc2.id]
  associate_public_ip_address = true

  tags = {
    Name = "EC2-VPC2-Test"
  }
}