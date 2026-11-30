locals {
  org       = "tf-core"
  project   = "lab01"
  namespace = "${local.org}-${local.project}"

  iamrole = {
    name = "instance"

    assume_role_policy = jsonencode({
      Version = "2012-10-17"
      Statement = [
        {
          Effect = "Allow"
          Action = "sts:AssumeRole"
          Principal = {
            Service = "ec2.amazonaws.com"
          }
        }
      ]
    })

    policy_arn = "arn:aws:iam::aws:policy/AmazonSSMManagedInstanceCore"
  }

  instance = {
    name = "ssm-test"

    ami           = "ami-03f8d2bb26cac5e1e"
    instance_type = var.instance_type

    allow_access = {
      port       = var.service_port
      cidr_block = var.cidr_blocks
    }
  }
}