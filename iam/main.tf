# --- Bucket the app reads from ---
resource "aws_s3_bucket" "app_data" {
  bucket        = var.app_bucket_name
  force_destroy = true # lab only
}

resource "aws_s3_bucket_versioning" "app_data" {
  bucket = aws_s3_bucket.app_data.id

  versioning_configuration {
    status = "Enabled"
  }
}

resource "aws_s3_bucket_server_side_encryption_configuration" "app_data" {
  bucket = aws_s3_bucket.app_data.id

  rule {
    apply_server_side_encryption_by_default {
      sse_algorithm = "AES256"
    }
  }
}

resource "aws_s3_bucket_public_access_block" "app_data" {
  bucket                  = aws_s3_bucket.app_data.id
  block_public_acls       = true
  block_public_policy     = true
  ignore_public_acls      = true
  restrict_public_buckets = true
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
    resources = [aws_s3_bucket.app_data.arn]
  }

  statement {
    sid       = "ReadObjects"
    effect    = "Allow"
    actions   = ["s3:GetObject"]
    resources = ["${aws_s3_bucket.app_data.arn}/*"]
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