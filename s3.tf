resource "aws_s3_bucket" "demo-assets" {
  bucket = "demo-assets"

  tags = {
    Environment = "production"
    team        = "platform"
  }
}
