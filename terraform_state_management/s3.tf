resource "aws_s3_bucket" "s3_state_bucket_remote" {
  bucket = "${var.env}-s3-state-bucket-remote-01"

  tags = {
    Name        = "${var.env}-s3-state-bucket-remote"
    Environment = var.env
  }
}