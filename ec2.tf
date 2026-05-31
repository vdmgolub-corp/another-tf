resource "aws_instance" "web" {
  ami           = "ami-0c94855ba95c71c99"
  instance_type = "t3.medium"

  root_block_device {
    volume_type           = "gp2"
    volume_size           = 20
    delete_on_termination = true
  }

  vpc_security_group_ids = []
  subnet_id              = ""

  associate_public_ip_address = true

  tags = {
    Name        = "web"
    Environment = "production"
    team        = "platform"
  }
}
