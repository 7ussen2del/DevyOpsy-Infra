terraform {
  backend "s3" {
    bucket         = "your-unique-tf-state-bucket"
    key            = "global/s3/terraform.tfstate"
    region         = "us-east-1"
    encrypt        = true
    use_lockfile   = true # For v1.10+; use dynamodb_table for older versions
  }
}