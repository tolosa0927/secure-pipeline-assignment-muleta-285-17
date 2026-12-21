
resource "aws_security_group" "insecure_sg" {
  name        = "secure-security-group"
  description = "Restricted security group for testing"

  ingress {
    description = "Allow SSH from a restricted IP"
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["192.0.2.10/32"]
  }

  egress {
    description = "Allow outbound HTTPS traffic only"
    from_port   = 443
    to_port     = 443
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }
}

resource "aws_network_interface" "example" {
  subnet_id       = "subnet-12345678"
  security_groups = [aws_security_group.insecure_sg.id]
}
