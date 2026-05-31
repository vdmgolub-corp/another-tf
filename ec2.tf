resource "aws_instance" "web" {
  ami           = "ami-0abc123def4567890"
  instance_type = "t3.medium"

  root_block_device {
    volume_size           = 20
    volume_type           = "gp3"
    delete_on_termination = true
  }

  network_interface {
    network_interface_id = "eni-0abc123def4567890"
    device_index         = 0
  }

  tags = {
    Name        = "web"
    Environment = "production"
    team        = "platform"
  }
}
