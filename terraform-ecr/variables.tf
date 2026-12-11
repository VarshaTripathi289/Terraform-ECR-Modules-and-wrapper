variable "aws_region" {
  description = "AWS region for private ECR"
  type        = string
  default     = "ap-south-1"
}

variable "repository_name" {
  description = "ECR repository name"
  type        = string
}

variable "repository_type" {
  description = "Public or Private ECR"
  type        = string
  default     = "private"

  validation {
    condition = contains(
      ["public", "private"],
      lower(var.repository_type)
    )
    error_message = "Repository type must be public or private."
  }
}

variable "image_tag_mutability" {
  description = "Image tag mutability"
  type        = string
  default     = "IMMUTABLE"

  validation {
    condition = contains(
      ["MUTABLE", "IMMUTABLE"],
      upper(var.image_tag_mutability)
    )
    error_message = "Use MUTABLE or IMMUTABLE."
  }
}

variable "scan_on_push" {
  type    = bool
  default = true
}

variable "tags" {
  type = map(string)

  default = {
    Environment = "dev"
    ManagedBy   = "Terraform"
  }
}
