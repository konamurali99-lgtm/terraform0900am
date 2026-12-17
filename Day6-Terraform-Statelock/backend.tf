terraform {
  backend "s3" {
    bucket         = "tfstatefile-bucket99"
    key            = "terraform.tfstate"
    use_lockfile   = true #s3 native locking supported tf version 1.0.0 and above
    #dynamodb_table = "terraform-state-locks" # Any version of Terraform supports this
    region         = "us-west-2"
    encrypt        = true
  }
}