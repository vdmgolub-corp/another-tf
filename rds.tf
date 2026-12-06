resource "aws_db_instance" "demo_primary" {
  identifier             = "demo-primary"
  engine                 = "mysql"
  engine_version         = "8.0"
  instance_class         = "db.t3.medium"
  allocated_storage      = 100
  max_allocated_storage  = 1000
  storage_type           = "gp2"
  storage_encrypted      = true
  db_name                = "demodb"
  username               = "admin"
  password               = null
  multi_az               = true
  publicly_accessible    = false
  skip_final_snapshot    = false
  final_snapshot_identifier = "demo-primary-final-snapshot"
  backup_retention_period   = 7
  backup_window             = "03:00-04:00"
  maintenance_window        = "mon:04:00-mon:05:00"
  deletion_protection       = true
  auto_minor_version_upgrade = true

  tags = {
    Name        = "demo-primary"
    Environment = "production"
    team        = "platform"
  }
}
