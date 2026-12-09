
terraform {
  backend "s3" {
    bucket       = "guvi-terraform-state-922030091905"
    key          = "dev/terraform.tfstate"
    region       = "ap-south-1"
    encrypt      = true
    use_lockfile = true
  }
}