provider "aws" {
  region = "us-east-1"
}

resource "aws_security_group" "trial" {
  name = "proofline-trial"
  description = "Trial security group"
  ingress {
    description = "SSH"
    from_port = 22
    to_port = 22
    protocol = "tcp"
    cidr_blocks = ["10.0.0.0/8"]
  }
}
