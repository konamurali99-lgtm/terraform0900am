resource "aws_instance" "my_instance" {
  ami = "ami-00f520ee0512d18fc"
  instance_type = "t2.medium"
  tags = {
    Name= "test"
  }

}