provider "aws" {
  region = "us-east-1"
}

resource "aws_security_group" "ping_server_sg" {
  name        = "ping_server_sg"
  description = "Allow port 8080 ingress"

  ingress {
    from_port   = 8080
    to_port     = 8080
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

data "aws_ami" "amazon_linux_2" {
  most_recent = true
  owners      = ["amazon"]

  filter {
    name   = "name"
    values = ["amzn2-ami-hvm-*-x86_64-gp2"]
  }
}

resource "aws_instance" "ping_server" {
  ami           = data.aws_ami.amazon_linux_2.id
  instance_type = "t3.micro"

  vpc_security_group_ids = [aws_security_group.ping_server_sg.id]

  user_data = <<-EOF
#!/bin/bash
yum update -y
yum install -y golang
export HOME=/root
export GOCACHE=/root/.cache/go-build

cat << 'GOEOF' > /home/ec2-user/main.go
package main
import (
    "fmt"
    "net/http"
)
func pingHandler(w http.ResponseWriter, r *http.Request) {
    fmt.Fprintf(w, "HELP.")
}
func main() {
    http.HandleFunc("/", pingHandler)
    http.ListenAndServe(":8080", nil)
}
GOEOF

chown ec2-user:ec2-user /home/ec2-user/main.go
cd /home/ec2-user
go build -o server main.go
nohup ./server > /home/ec2-user/server.log 2>&1 &
EOF
  tags = {
    Name = "PingServer"
  }
}

output "instance_public_ip" {
  value = aws_instance.ping_server.public_ip
}
