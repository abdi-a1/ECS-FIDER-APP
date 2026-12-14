resource "aws_ecr_repository" "fider" {
  name                 = "fider"
  image_tag_mutability = "IMMUTABLE"

  image_scanning_configuration {
    scan_on_push = true
  }

}

import {
  to = aws_ecr_repository.fider
  id = "fider"
}

resource "aws_ecr_lifecycle_policy" "fider" {
  repository = aws_ecr_repository.fider.name

  policy = <<EOF
{
  "rules": [
    {
      "rulePriority": 1,
      "description": "Expire untagged images older than 30 days",
      "selection": {
        "tagStatus": "untagged",
        "countType": "sinceImagePushed",
        "countUnit": "days",
        "countNumber": 30
      },
      "action": {
        "type": "expire"
      }
    }
  ]
}
EOF 
}