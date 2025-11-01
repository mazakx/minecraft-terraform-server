terraform {
  backend "s3" {
    bucket  = # your_bucket_name eg: "my-terraform-state-bucket"
    key     = # filepath for the tfstate file, eg: "minecraft-server/test/lockout_test_env.tfstate"
    region  = # your_aws_region eg: "eu-west-2"
    encrypt = true
  }
}

provider "aws" {
  region = # your_aws_region eg: "eu-west-2"
}