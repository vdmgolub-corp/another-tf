resource "aws_db_instance" "demo_primary" {
  identifier        = "demo-primary"
  engine            = "mysql"
  engine_version    = "8.0"
  instance_class    = "db.t3.medium"
  allocated_storage = 100
  storage_type      = "gp2"

  db_name  = "demodb"
  username = "admin"
  password = "CHANGE_ME"

  multi_az               = true
  publicly_accessible    = false
  skip_final_snapshot    = false
  deletion_protection    = true

  tags = {
    Environment = "production"
    team        = "platform"
  }
}
