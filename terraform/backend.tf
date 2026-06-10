terraform {

  backend "s3" {

    bucket = "terraform-bedrock-state-segun"

    key = "project-bedrock/terraform.tfstate"

    region = "us-east-1"

    encrypt = true
  }
}
