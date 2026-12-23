module "platform" {
  source = "../../modules/eks-platform"
  name   = "sentinel-dev"
  azs    = ["ap-south-1a", "ap-south-1b"]
}