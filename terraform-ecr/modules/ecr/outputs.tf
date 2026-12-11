output "repository_name" {
  value = var.repository_name
}

output "repository_type" {
  value = var.repository_type
}

output "repository_url" {
  value = local.is_private ? (
    aws_ecr_repository.private[0].repository_url
  ) : (
    aws_ecrpublic_repository.public[0].repository_uri
  )
}

output "repository_arn" {
  value = local.is_private ? (
    aws_ecr_repository.private[0].arn
  ) : (
    aws_ecrpublic_repository.public[0].arn
  )
}
