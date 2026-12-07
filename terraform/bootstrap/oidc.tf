data "tls_certificate" "github" {
  url = "https://token.actions.githubusercontent.com/.well-known/openid-configuration"
}

resource "aws_iam_openid_connect_provider" "github" {
  url             = "https://token.actions.githubusercontent.com"
  client_id_list  = ["sts.amazonaws.com"]
  thumbprint_list = [data.tls_certificate.github.certificates[0].sha1_fingerprint]

  tags = {
    Name    = "github-actions-oidc"
    Purpose = "CI/CD pipeline authentication"
  }
}

data "aws_iam_policy_document" "github_actions_trust" {
  statement {
    effect  = "Allow"
    actions = ["sts:AssumeRoleWithWebIdentity"]

    principals {
      type        = "Federated"
      identifiers = [aws_iam_openid_connect_provider.github.arn]
    }

    # Lock this down to your specific repo and branches
    condition {
      test     = "StringLike"
      variable = "token.actions.githubusercontent.com:sub"
      values   = var.allowed_subjects
    }

    condition {
      test     = "StringEquals"
      variable = "token.actions.githubusercontent.com:aud"
      values   = ["sts.amazonaws.com"]
    }
  }
}

resource "aws_iam_role" "github_actions" {
  name               = var.role_name
  assume_role_policy = data.aws_iam_policy_document.github_actions_trust.json

  tags = {
    Name    = var.role_name
    Purpose = "GitHub Actions CI/CD for ECS"
  }
}

# Permission policy for GitHub Actions role.

resource "aws_iam_role_policy_attachment" "power_user" {
  role       = aws_iam_role.github_actions.name
  policy_arn = "arn:aws:iam::aws:policy/PowerUserAccess"
}

data "aws_iam_policy_document" "iam_scoped" {
  statement {
    sid     = "ManageProjectIAM"
    effect  = "Allow"
    actions = ["iam:*"]
    resources = [
      "arn:aws:iam::${data.aws_caller_identity.current.account_id}:role/fider-*",
      "arn:aws:iam::${data.aws_caller_identity.current.account_id}:policy/fider-*",
      "arn:aws:iam::${data.aws_caller_identity.current.account_id}:user/fider-*",
    ]
  }

  statement {
    sid       = "ReadIAM"
    effect    = "Allow"
    actions   = ["iam:Get*", "iam:List*"]
    resources = ["*"]
  }

  statement {
    sid       = "ServiceLinkedRoles"
    effect    = "Allow"
    actions   = ["iam:CreateServiceLinkedRole"]
    resources = ["*"]
  }
}

resource "aws_iam_policy" "iam_scoped" {
  name        = "${var.role_name}-policy"
  description = "Least privilege permissions for GitHub Actions CI/CD pipeline"
  policy      = data.aws_iam_policy_document.iam_scoped.json
}

resource "aws_iam_role_policy_attachment" "iam_scoped" {
  role       = aws_iam_role.github_actions.name
  policy_arn = aws_iam_policy.iam_scoped.arn
}
