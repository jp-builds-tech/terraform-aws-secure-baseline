module "state" {
  source = "../modules/secure-bucket"

  bucket_name   = var.state_bucket_name
  force_destroy = true # lab only
}