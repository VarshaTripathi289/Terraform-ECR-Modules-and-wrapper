module "ecr" {
  source = "./modules/ecr"

  providers = {
    aws           = aws
    aws.us_east_1 = aws.us_east_1
  }

  repository_name       = var.repository_name
  repository_type       = var.repository_type
  image_tag_mutability  = var.image_tag_mutability
  scan_on_push          = var.scan_on_push
  tags                  = var.tags
}
