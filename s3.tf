resource "aws_s3_bucket" "assets" {
  bucket = "demo-assets"

  tags = {
    Environment = "production"
    team        = "platform"
  }
}
