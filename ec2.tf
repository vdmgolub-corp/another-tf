resource "aws_instance" "web" {
  ami           = "ami-0c02fb55956c7d316"
  instance_type = "t3.medium"
  subnet_id     = "subnet-00000000000000000"

  tags = {
    Environment = "production"
    team        = "platform"
  }
}
