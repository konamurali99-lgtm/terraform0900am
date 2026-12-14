## Creation of VPC ##
resource "aws_vpc" "dev" {
  cidr_block = "10.0.0.0/16"
  tags = {
    Name = "kona_vpc"
  }
}

## Creation of Subnets ##
resource "aws_subnet" "dev-1" {
  cidr_block = "10.0.0.0/24"
  vpc_id = aws_vpc.dev.id
  tags = {
    Name = "Dev-pub-subnet-1"
  }
}

## Creation of InternetGateway ##
resource "aws_internet_gateway" "dev" {
  vpc_id = aws_vpc.dev.id
  tags = {
    Name = "My-IGW"
  }
}

## creation of Route Table ##
resource "aws_route_table" "dev" {
  vpc_id = aws_vpc.dev.id
  tags = {
    Name = "My-RT-1"
  }
  route  {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.dev.id
    
  }
}

## Pub route table association to Pub subnets ##
resource "aws_route_table_association" "dev" {
route_table_id = aws_route_table.dev.id
subnet_id = aws_subnet.dev-1.id
  
}


## Creation of Elastic IP ##

resource "aws_eip" "dev" {
  domain = "vpc"

  tags = {
    Name = "My-EIP"
  }
}

## Creation of NAT Gateway ##
resource "aws_nat_gateway" "dev" {
  allocation_id = aws_eip.dev.id
  subnet_id     = aws_subnet.dev-1.id

  tags = {
    Name = "My-NAT-GW"
  }

  depends_on = [aws_internet_gateway.dev]
}

## Creation of Private Subnet ##
resource "aws_subnet" "dev-2" {
  vpc_id     = aws_vpc.dev.id
  cidr_block = "10.0.1.0/24"

  tags = {
    Name = "Dev-Pvt-Subnet-1"
  }
}

## Creation of Private Route Table ##

resource "aws_route_table" "pvt" {
  vpc_id = aws_vpc.dev.id

  tags = {
    Name = "My-Pvt-RT"
  }

  route {
    cidr_block     = "0.0.0.0/0"
    nat_gateway_id = aws_nat_gateway.dev.id
  }
}

## Association of Private RT to Private Subnet ##
resource "aws_route_table_association" "pvt" {
  route_table_id = aws_route_table.pvt.id
  subnet_id      = aws_subnet.dev-2.id
}


## Creation of Security Group ##

resource "aws_security_group" "dev" {
  name        = "My-SG"
  description = "Allow SSH and HTTP inbound traffic"
  vpc_id      = aws_vpc.dev.id

  ## Inbound Rules ##

  ingress {
    description = "Allow SSH"
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    description = "Allow HTTP"
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  ## Outbound Rules ##

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "My-SG"
  }
}

## Creation of Server  ##
resource "aws_instance" "dev" {
    ami = "ami-077b05da33b42e8ba"
  instance_type = "t3.micro"
  subnet_id = aws_subnet.dev-1.id
  vpc_security_group_ids = [aws_security_group.dev.id]

}

resource "aws_s3_bucket" "dev" {
    bucket = "kona99bucket"
  
}