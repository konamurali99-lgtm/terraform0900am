resource "aws_vpc" "dev" {
  cidr_block = var.cidr
  tags = {
    Name = var.name
  }
}

resource "aws_subnet" "konapvtsubnet" {
  vpc_id = aws_vpc.dev.id
  cidr_block = var.aws_subnet

}