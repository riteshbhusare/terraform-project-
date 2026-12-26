resource "aws_s3_bucket" "web" {
  bucket = var.bucket_name

  tags = {
    Name    = var.bucket_name
    Project = var.aws_project
  }
}
