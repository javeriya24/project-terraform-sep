terraform {
  backend "s3" {
    bucket = "oryxlabs-tf-state"
    key    = "dev-firewall-1/account"
    region = "us-east-1"
  }
}
