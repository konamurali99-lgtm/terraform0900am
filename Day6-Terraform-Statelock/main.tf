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

resource "aws_s3_bucket" "name" {
bucket = "kona99bucket-test"  
}

resource "aws_sns_topic" "name" {
  name = "test-topic"
}

resource "aws_subnet" "mypvtsubnet-2" {
  vpc_id = aws_vpc.kona.id
  cidr_block = "10.0.1.0/24"
}