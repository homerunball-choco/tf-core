locals {
    org = "tf-core"
    project = "lab01"

    namespace = "${local.org}-${local.project}"

    sg = {
        name = format("%s-%s-sg-web", local.namespace, local.project)

        tags = {
            name = join("-", [local.namespace, local.project, "sg", "web"])
        }
    }

    intance = {
        ami = "ami-0c55b159cbfafe1f0" #일본 리전 기준 Amazon Linux 2 AMI
        instance_type = var.env == "dev" ? "t3.large" : "t3.small"
    }
}