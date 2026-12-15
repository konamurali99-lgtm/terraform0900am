resource "aws_vpc" "dev" {
  cidr_block = "10.0.0.0/16"
  tags = {
    Name = "Web Server"
  }
}

resource "aws_subnet" "konapvtsubnet" {
  vpc_id = aws_vpc.dev.id
  cidr_block = "10.0.0.0/24"

}