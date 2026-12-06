# --- Bucket the app reads from ---
module "app_data" {
  source = "../modules/secure-bucket"

  bucket_name   = var.app_bucket_name
  force_destroy = true # lab only
}

# --- Trust policy: who can assume the role ---
data "aws_iam_policy_document" "assume_role" {
  statement {
    effect  = "Allow"
    actions = ["sts:AssumeRole"]

    principals {
      type        = "Service"
      identifiers = ["lambda.amazonaws.com"]
    }
  }
}

resource "aws_iam_role" "app_reader" {
  name               = "app-s3-reader"
  assume_role_policy = data.aws_iam_policy_document.assume_role.json
}

# --- Permissions policy: what the role can do ---
data "aws_iam_policy_document" "app_reader" {
  statement {
    sid       = "ListTheBucket"
    effect    = "Allow"
    actions   = ["s3:ListBucket"]
    resources = [module.app_data.bucket_arn]
  }

  statement {
    sid       = "ReadObjects"
    effect    = "Allow"
    actions   = ["s3:GetObject"]
    resources = ["${module.app_data.bucket_arn}/*"]
  }
}

resource "aws_iam_policy" "app_reader" {
  name        = "app-s3-reader"
  description = "Read-only access to the app data bucket"
  policy      = data.aws_iam_policy_document.app_reader.json
}

resource "aws_iam_role_policy_attachment" "app_reader" {
  role       = aws_iam_role.app_reader.name
  policy_arn = aws_iam_policy.app_reader.arn
}