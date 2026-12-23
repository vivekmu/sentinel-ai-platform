variable "name" {
  description = "Name for the VPC and EKS cluster"
  type        = string
}

variable "azs" {
  description = "Availability zones (two)"
  type        = list(string)
}