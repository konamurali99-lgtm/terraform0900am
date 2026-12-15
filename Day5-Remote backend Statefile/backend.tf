
terraform {
  backend "s3" {
    bucket         = "tfstatefile-bucket99"
    key            = "terraform.tfstate"
    region         = "us-east-1"
    encrypt        = true
  }
}
