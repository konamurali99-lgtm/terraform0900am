resource "aws_vpc" "kona" {
  cidr_block = "10.0.0.0/16"
  tags = {
    Name = "Web Server"
  }
}

resource "aws_subnet" "mypvtsubnet" {
  vpc_id = aws_vpc.kona.id
  cidr_block = "10.0.0.0/24"
}