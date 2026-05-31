resource "aws_s3_bucket" "demo_assets" {
  bucket = "demo-assets"

  tags = {
    Environment = "production"
    team        = "platform"
  }
}
