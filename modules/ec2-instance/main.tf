resource "aws_security_group" "web" {
  name   = "${var.aws_project}-web-sg"
  vpc_id = var.vpc_id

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
    Name = "${var.aws_project}web-sg"
  }
}

resource "aws_instance" "web" {
  ami                    = var.instance_ami
  instance_type          = var.instance_type
  subnet_id              = var.public_subnet_id
  vpc_security_group_ids = [aws_security_group.web.id]

  user_data = <<-EOF
    #!/bin/bash
    set -e
    yum install -y httpd

    cat > /var/www/html/index.html <<'HTML'
    <!DOCTYPE html>
    <html lang="en">
    <head>
      <meta charset="UTF-8">
      <title>Ritesh | Terraform Project</title>
    </head>
    <body>
      <h1>Hello, I am Ritesh Bhusare!</h1>
      <p>Aspiring Cloud and DevOps Engineer</p>
      <p>This website runs on an EC2 instance provisioned using Terraform.</p>
    </body>
    </html>
    HTML

    systemctl enable --now httpd
  EOF

  tags = {
    Name = "${var.aws_project}-web"
  }
}

