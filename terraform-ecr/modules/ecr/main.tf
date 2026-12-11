locals {
  is_private = lower(var.repository_type) == "private"
  is_public  = lower(var.repository_type) == "public"
}

# Private ECR Repository

resource "aws_ecr_repository" "private" {

  count = local.is_private ? 1 : 0

  name = var.repository_name

  image_tag_mutability = upper(
    var.image_tag_mutability
  )

  image_scanning_configuration {
    scan_on_push = var.scan_on_push
  }

  encryption_configuration {
    encryption_type = "AES256"
  }

  tags = var.tags
}


# Public ECR Repository

resource "aws_ecrpublic_repository" "public" {

  provider = aws.us_east_1

  count = local.is_public ? 1 : 0

  repository_name = var.repository_name

  catalog_data {
    description = "Created using Terraform"
  }

  tags = var.tags
}
