
resource "aws_db_instance" "eficar_develop" {
  allocated_storage                     = 50
  availability_zone                     = "ap-northeast-2c"
  backup_window                         = "23:00-00:00"
  ca_cert_identifier                    = "rds-ca-rsa2048-g1"
  db_subnet_group_name                  = aws_db_subnet_group.default_vpc_0293339f25b389579.id
  delete_automated_backups              = true
  engine                                = "postgres"
  engine_version                        = "16.10"
  iam_database_authentication_enabled   = true
  identifier                            = "eficar-develop"
  instance_class                        = "db.t3.medium"
  iops                                  = 3000
  license_model                         = "postgresql-license"
  maintenance_window                    = "mon:00:00-mon:20:00"
  monitoring_role_arn                   = aws_iam_role.rds_monitoring_role.arn
  option_group_name                     = "default:postgres-16"
  parameter_group_name                  = aws_db_parameter_group.eficar_rds.id
  performance_insights_enabled          = true
  performance_insights_kms_key_id       = "arn:aws:kms:ap-northeast-2:850995566165:key/f479dc53-bb37-4f36-a300-41adf275c321"
  performance_insights_retention_period = 7
  port                                  = 5432
  skip_final_snapshot                   = true
  storage_type                          = "gp3"
  username                              = "eficar"
  vpc_security_group_ids                = [aws_security_group.sg_08e2da5e1270a9968.id]
}

resource "aws_db_instance" "eficar_prod" {
  allocated_storage                     = 500
  auto_minor_version_upgrade            = true
  availability_zone                     = "ap-northeast-2b"
  backup_retention_period               = 7
  backup_window                         = "00:00-05:00"
  ca_cert_identifier                    = "rds-ca-rsa2048-g1"
  copy_tags_to_snapshot                 = true
  db_name                               = "eficar"
  db_subnet_group_name                  = aws_db_subnet_group.default_vpc_0293339f25b389579.id
  delete_automated_backups              = true
  deletion_protection                   = true
  engine                                = "postgres"
  engine_version                        = "16.8"
  identifier                            = "eficar-prod"
  instance_class                        = "db.t3.xlarge"
  license_model                         = "postgresql-license"
  maintenance_window                    = "mon:17:11-mon:17:41"
  max_allocated_storage                 = 1000
  monitoring_interval                   = 60
  monitoring_role_arn                   = aws_iam_role.rds_monitoring_role.arn
  multi_az                              = true
  option_group_name                     = "default:postgres-16"
  parameter_group_name                  = aws_db_parameter_group.eficar_rds.id
  performance_insights_enabled          = true
  performance_insights_kms_key_id       = "arn:aws:kms:ap-northeast-2:850995566165:key/f479dc53-bb37-4f36-a300-41adf275c321"
  performance_insights_retention_period = 7
  port                                  = 5432
  skip_final_snapshot                   = true
  storage_type                          = "gp2"
  username                              = "eficar"
  vpc_security_group_ids                = [aws_security_group.sg_08e2da5e1270a9968.id]
}

resource "aws_db_parameter_group" "default_postgres16" {
  description = "Default parameter group for postgres16"
  family      = "postgres16"
  name        = "default.postgres16"
}

resource "aws_db_parameter_group" "eficar_rds" {
  description = "EFICAR-RDS"
  family      = "postgres16"
  name        = "eficar-rds"
  parameter {
    apply_method = "immediate"
    name         = "rds.force_ssl"
    value        = "0"
  }

  parameter {
    apply_method = "immediate"
    name         = "timezone"
    value        = "Asia/Seoul"
  }

}

resource "aws_db_parameter_group" "ssl" {
  description = "test"
  family      = "postgres16"
  name        = "ssl"
  parameter {
    apply_method = "immediate"
    name         = "rds.force_ssl"
    value        = aws_db_instance.eficar_develop.backup_retention_period
  }

}

resource "aws_db_subnet_group" "default_vpc_0293339f25b389579" {
  description = "Created from the RDS Management Console"
  name        = "default-vpc-0293339f25b389579"
  subnet_ids  = [aws_subnet.eficar_pub_bastion.id, aws_subnet.ZxWtq.id, aws_subnet.GlodT.id, aws_subnet.eficar_pub_nat.id, aws_subnet.eficar_private_eks.id]
}
