
resource "aws_ebs_volume" "vol_030aa38133f42e927" {
  availability_zone = "ap-northeast-2a"
  iops              = 3000
  size              = 20
  throughput        = 125
  type              = "gp3"
}

resource "aws_ebs_volume" "vol_03cc43b4ad10f8ee3" {
  availability_zone = "ap-northeast-2a"
  iops              = 3000
  size              = 20
  throughput        = 125
  type              = "gp3"
}

resource "aws_ebs_volume" "vol_065e568c09d7a4a78" {
  availability_zone = aws_db_instance.eficar_prod.availability_zone
  iops              = 3000
  size              = 25
  throughput        = 125
  type              = "gp3"
}

resource "aws_ebs_volume" "vol_09c3bc9b7fc4c2704" {
  availability_zone = "ap-northeast-2a"
  iops              = 3000
  size              = 25
  throughput        = 125
  type              = "gp3"
}

resource "aws_ebs_volume" "vol_0fb966ccff8b29439" {
  availability_zone = "ap-northeast-2a"
  iops              = 3000
  size              = 50
  throughput        = 125
  type              = "gp3"
}
