resource "aws_db_instance" "primary" {
  identifier = "demo-primary"

  tags = {
    Environment = "production"
    team        = "platform"
  }
}
