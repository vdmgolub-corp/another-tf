resource "aws_db_instance" "demo_primary" {
  identifier        = "demo-primary"
  engine            = "mysql"
  engine_version    = "8.0"
  instance_class    = "db.t3.medium"
  allocated_storage = 20

  username = "admin"
  password = "changeme"

  skip_final_snapshot = true

  tags = {
    Environment = "production"
    team        = "platform"
  }
}
