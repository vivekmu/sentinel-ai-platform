provider "aws" {
  region = "ap-south-1"

  default_tags {
    tags = {
      Project     = "sentinel-ai"
      Environment = "dev"
      ManagedBy   = "terraform"
    }
  }
}