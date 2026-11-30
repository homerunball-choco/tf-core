# 신뢰 정책
resource "aws_iam_role" "instance" {
  name = "${local.namespace}-iamrole-${local.iamrole.name}"

  assume_role_policy = local.iamrole.assume_role_policy

  tags = {
    Name = "${local.namespace}-iamrole-${local.iamrole.name}"
  }
}

# IAM Role
resource "aws_iam_role_policy_attachment" "instance" {
  role = aws_iam_role.instance.name

  # 권한 정책
  policy_arn = local.iamrole.policy_arn
}

# IAM profile
resource "aws_iam_instance_profile" "instance" {
  name = "${local.namespace}-iamprofile-instance"

  role = aws_iam_role.instance.name

  tags = {
    Name = "${local.namespace}-iamprofile-instance"
  }
}

# 보안 그룹
resource "aws_security_group" "instance" {
  name = "${local.namespace}-sg-${local.instance.name}"

  vpc_id = local.vpc_id

  ingress {
    from_port   = local.instance.allow_access.port
    to_port     = local.instance.allow_access.port
    protocol    = "tcp"
    cidr_blocks = local.instance.allow_access.cidr_block
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "${local.namespace}-sg-instance"
  }
}

# 인스턴스 만들기
resource "aws_instance" "app" {
  ami                         = local.instance.ami
  instance_type               = local.instance.instance_type
  associate_public_ip_address = local.instance.associate_public_ip_address
  subnet_id                   = local.instance.subnet_id

  vpc_security_group_ids = [aws_security_group.instance.id]
  iam_instance_profile   = aws_iam_instance_profile.instance.name

  # 명시적으로 의존 관계 선언
  depends_on = [aws_iam_role_policy_attachment.instance]

  tags = {
    Name = "${local.namespace}-instance-ssm-${local.instance.name}"
  }
}