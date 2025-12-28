resource "aws_eip" "sunday-funday-nat-eip" {
  domain           = "vpc"
  
  tags = {
    Name = "sunday-funday-nat-eip"
  }

  depends_on = [ aws_internet_gateway.igw ]  # explict dependency 
}

resource "aws_nat_gateway" "main" {
  allocation_id = aws_eip.sunday-funday-nat-eip.id     # implict dependency for eip
  subnet_id     = aws_subnet.public-us-east-2a.id

  tags = {
    Name = "sunday-funday-nat-gateway"
  }

  # To ensure proper ordering, it is recommended to add an explicit dependency
  # on the Internet Gateway for the VPC.
  depends_on = [ aws_internet_gateway.igw ]
}