provider "aws" {
  region = var.region

  default_tags {
    tags = {
      Project   = "escola-da-nuvem"
      Lab       = "lab-03-ec2-web-server"
      ManagedBy = "Terraform"
      Purpose   = "Education"
    }
  }
}
