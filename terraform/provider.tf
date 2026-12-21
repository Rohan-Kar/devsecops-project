provider "aws" {
  region = "ap-south-1"

  default_tags {
    tags = {
      Project   = "devsecops-project"
      ManagedBy = "terraform"
    }
  }
}