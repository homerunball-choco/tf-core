locals {
  namespace = var.namespace
  
  subnet = {
    Name = "public-a"

    vpc_id = var.vpc_id
  }
}