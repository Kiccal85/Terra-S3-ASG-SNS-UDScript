resource "aws_security_group" "kyle-sg" {
  name        = "kyle-sg"
  description = "Allow inbound traffic and all outbound traffic to the bank"
  vpc_id      = aws_vpc.sunday-funday-vpc.id

  tags = {
    Name = "kyle-sg"
  }
}

resource "aws_vpc_security_group_ingress_rule" "kyle-sg-ssh" {
  description       = "SSH from anywhere"
  security_group_id = aws_security_group.kyle-sg.id
  cidr_ipv4         = "0.0.0.0/0"
  from_port         = 22
  ip_protocol       = "tcp"
  to_port           = 22
  tags = {
    Name = "SSH"
  }
}

resource "aws_vpc_security_group_ingress_rule" "kyle-sg-http" {
  description       = "http from anywhere"
  security_group_id = aws_security_group.kyle-sg.id
  cidr_ipv4         = "0.0.0.0/0"
  from_port         = 80
  ip_protocol       = "tcp"
  to_port           = 80
  tags = {
    Name = "HTTP"
  }
}
resource "aws_vpc_security_group_egress_rule" "kyle-sg-egress-allow-all-ipv4" {
  security_group_id = aws_security_group.kyle-sg.id
  cidr_ipv4         = "0.0.0.0/0"
  ip_protocol       = "-1" # semantically equivalent to all ports
}

resource "aws_security_group" "app1-sg2-LB01" {
  name        = "app1-sg2-LB01"
  description = "app1-sg2-LB01"
  vpc_id      = aws_vpc.sunday-funday-vpc.id

  ingress {
    description = "MyHomePage"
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
    Name    = "app1-sg2-LB01"
    Service = "application1"
    Owner   = ""
    Planet   = "Mustafar"
  }

}