resource "aws_db_instance" "demo_primary" {
  identifier        = "demo-primary"
  engine            = "mysql"
  engine_version    = "8.0"
  instance_class    = "db.t3.medium"
  storage_type      = "gp2"
  allocated_storage = 20

  db_name  = "demodb"
  username = "admin"
  password = "CHANGE_ME"

  multi_az               = false
  publicly_accessible    = false
  skip_final_snapshot    = true
  deletion_protection    = false
  apply_immediately      = false

  tags = {
    Name        = "demo-primary"
    Environment = "production"
    team        = "platform"
  }
}
