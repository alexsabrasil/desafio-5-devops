terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }

  required_version = ">= 1.5.0"
}

provider "aws" {
  region                      = "us-east-1"
  access_key                  = "test"
  secret_key                  = "test"
  skip_credentials_validation = true
  skip_metadata_api_check     = true
  skip_requesting_account_id  = true

  endpoints {
    ec2 = "http://localhost:4566"
  }
}

resource "aws_security_group" "api_sg" {
  name        = "desafio5-api-sg"
  description = "Security Group para API Node do Desafio 5"

  ingress {
    description = "Permitir acesso a API Node"
    from_port   = 3000
    to_port     = 3000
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

resource "aws_instance" "api_server" {
  ami                         = "ami-12345678"
  instance_type               = "t2.micro"
  user_data_replace_on_change = true

  security_groups = [
    aws_security_group.api_sg.name
  ]

  user_data = <<-EOF
#!/bin/bash

apt-get update -y
apt-get install -y nodejs npm

mkdir -p /opt/desafio5/src/routes
mkdir -p /opt/desafio5/src/controllers

echo '${base64encode(file("${path.module}/../package.json"))}' | base64 -d > /opt/desafio5/package.json

echo '${base64encode(file("${path.module}/../src/app.js"))}' | base64 -d > /opt/desafio5/src/app.js

echo '${base64encode(file("${path.module}/../src/server.js"))}' | base64 -d > /opt/desafio5/src/server.js

echo '${base64encode(file("${path.module}/../src/routes/user.routes.js"))}' | base64 -d > /opt/desafio5/src/routes/user.routes.js

echo '${base64encode(file("${path.module}/../src/controllers/user.controller.js"))}' | base64 -d > /opt/desafio5/src/controllers/user.controller.js

cd /opt/desafio5
npm install --omit=dev

nohup npm start > /var/log/desafio5-api.log 2>&1 &
EOF

  tags = {
    Name = "desafio5-api-server"
  }
}

