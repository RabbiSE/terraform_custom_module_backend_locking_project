# s3
resource "aws_s3_bucket" "s3_bucket" {
  bucket = "${var.env}-s3-bucket-010"

  tags = {
    Name        = "${var.env}-s3-bucket"
    Environment = var.env
  }
}