terraform {
  backend "s3" {
    bucket       = "w33k7-practice-123456790"
    key          = "week10/terraform.tfstate"
    region       = "us-east-1"
    use_lockfile = false
  }
}