resource "aws_instance" "web" {
  tags = {
    Environment = "production"
    team        = "platform"
  }
}
