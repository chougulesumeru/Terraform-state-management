resource "aws_s3_bucket" "state-bucket" {
  bucket = "state-s3-bkt"
  region = "us-east-2"
}
