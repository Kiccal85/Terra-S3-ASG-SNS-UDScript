resource "aws_internet_gateway" "igw" {
  vpc_id = aws_vpc.sunday-funday-vpc.id

  tags = {
    Name    = "main_IGW"
    Service = "application1"
    Owner   = "Chewbacca"
    Planet  = "Mustafar"
  }
}