data "aws_ami" "al2023" {
  most_recent = true
  owners      = ["amazon"]
  filter {
    name   = "name"
    values = ["al2023-ami-2023.*-x86_64"]
  }
}
resource "aws_security_group" "web" {
  name        = "foodkart-${var.env}-web-sg"
  description = "FoodKart web: port 80 in"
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
  tags = { Name = "foodkart-${var.env}-web-sg" }
}
resource "aws_instance" "app" {
  ami                    = data.aws_ami.al2023.id
  instance_type          = var.instance_type
  vpc_security_group_ids = [aws_security_group.web.id]
  user_data              = <<-EOT
    #!/bin/bash
    dnf install -y nginx
    echo "FoodKart ${var.env} - built by Terraform" > /usr/share/nginx/html/index.html
    systemctl enable --now nginx
  EOT
  tags                   = { Name = "foodkart-${var.env}-web", Owner = "dipanshu" }
}
