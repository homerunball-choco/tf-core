locals {
  org     = "tf-core"
  project = "lab03"

  namespace = "${local.org}-${local.project}"

  # 신뢰 정책
  iamrole = {
    name = "instance"

    assume_role_policy = jsonencode(
      {
        Version = "2012-10-17",
        Statement = [{
          Effect = "Allow"
          Action = ["sts:AssumeRole"]
          Principal = {
            Service = ["ec2.amazonaws.com"]
          }
        }]
    })
  }

  # 인스턴스 생성에 필요한 정보
  instance = {
    name = "ssm-test"

    ami  = "ami-0c003e98ceffee43e"
    instance_type = "t3.small"
    associate_public_ip_address = true

    allow_access = {
      port = 80
      cidr_block = ["0.0.0.0/0"]
    }

  }

}