
resource "aws_instance" "YjqsV" {
  tags = {
    Name                                       = "[EKS]"
    "eks:cluster-name"                         = "EFICAR-CLUSTER"
    "eks:nodegroup-name"                       = "EFICAR-PRODUCTION-GROUP"
    "k8s.io/cluster-autoscaler/EFICAR-CLUSTER" = "owned"
    "k8s.io/cluster-autoscaler/enabled"        = "true"
    "kubernetes.io/cluster/EFICAR-CLUSTER"     = "owned"
  }

  tags_all = {
    Name                                       = "[EKS]"
    "eks:cluster-name"                         = aws_eks_cluster.eficar_cluster.id
    "eks:nodegroup-name"                       = "EFICAR-PRODUCTION-GROUP"
    "k8s.io/cluster-autoscaler/EFICAR-CLUSTER" = "owned"
    "k8s.io/cluster-autoscaler/enabled"        = aws_vpc.eficar_eks_vpc.enable_dns_support
    "kubernetes.io/cluster/EFICAR-CLUSTER"     = "owned"
  }

  ami               = "ami-0607f8c9309a68c95"
  availability_zone = aws_db_instance.eficar_develop.availability_zone
  capacity_reservation_specification {
    capacity_reservation_preference = "open"
  }
  credit_specification {
    cpu_credits = "unlimited"
  }

  iam_instance_profile                 = aws_iam_instance_profile.eks_9aca5d19_8275_db04_a39c_1d33bad5fd20.id
  instance_initiated_shutdown_behavior = "stop"
  instance_type                        = "t3a.xlarge"
  launch_template {
    id = aws_launch_template.lt_081fedbedfdf28c3b.id
  }

  metadata_options {
    http_endpoint               = "enabled"
    http_put_response_hop_limit = 1
    http_tokens                 = "required"
    instance_metadata_tags      = "disabled"
  }

  private_ip = "198.168.40.108"
  root_block_device {
    delete_on_termination = true
    iops                  = 3000
    throughput            = 125
    volume_size           = 20
    volume_type           = "gp3"
  }

  secondary_private_ips  = ["198.168.40.59", "198.168.40.196", "198.168.40.80", "198.168.40.127", "198.168.40.137", "198.168.40.216", "198.168.40.234", "198.168.40.42", "198.168.40.218", "198.168.40.114", "198.168.40.141", "198.168.40.5", "198.168.40.24", "198.168.40.74"]
  source_dest_check      = true
  subnet_id              = aws_subnet.eficar_private_eks.id
  tenancy                = "default"
  user_data              = "0830456e15b732db273142753844bcce529f18ae"
  vpc_security_group_ids = [aws_security_group.eks_cluster_sg_eficar_cluster_1745541113.id]
}

resource "aws_instance" "_be__eficar_external_java_backend" {
  tags = {
    Name = "[BE] eficar-external-java-backend"
  }

  tags_all = {
    Name = "[BE] eficar-external-java-backend"
  }

  ami                         = "ami-0a71e3eb8b23101ed"
  associate_public_ip_address = true
  availability_zone           = "ap-northeast-2a"
  capacity_reservation_specification {
    capacity_reservation_preference = "open"
  }

  credit_specification {
    cpu_credits = "unlimited"
  }

  ebs_optimized                        = true
  instance_initiated_shutdown_behavior = "stop"
  instance_type                        = "t3.small"
  key_name                             = aws_key_pair.eficar_key.key_name
  metadata_options {
    http_endpoint               = "enabled"
    http_put_response_hop_limit = 2
    http_tokens                 = "required"
    instance_metadata_tags      = "disabled"
  }

  private_ip = "10.0.12.23"
  root_block_device {
    delete_on_termination = true
    iops                  = 3000
    throughput            = 125
    volume_size           = 50
    volume_type           = "gp3"
  }

  source_dest_check      = true
  subnet_id              = aws_subnet.eficar_window_subnet_public1_ap_northeast_2a.id
  tenancy                = aws_vpc.eficar_eks_vpc.instance_tenancy
  vpc_security_group_ids = [aws_security_group.sg_002859b6be6a77a51.id]
}

resource "aws_instance" "_be__eficar_python_server" {
  tags = {
    Name = "[BE] eficar-python-server"
  }

  tags_all = {
    Name = "[BE] eficar-python-server"
  }

  ami                         = "ami-08943a151bd468f4e"
  associate_public_ip_address = true
  availability_zone           = "ap-northeast-2a"
  capacity_reservation_specification {
    capacity_reservation_preference = "open"
  }

  credit_specification {
    cpu_credits = "unlimited"
  }

  ebs_optimized                        = true
  instance_initiated_shutdown_behavior = "stop"
  instance_type                        = "t3.large"
  key_name                             = aws_key_pair.eficar_key.id
  metadata_options {
    http_endpoint               = "enabled"
    http_put_response_hop_limit = 2
    http_tokens                 = "required"
    instance_metadata_tags      = "disabled"
  }

  private_ip = "10.0.2.75"
  root_block_device {
    delete_on_termination = true
    iops                  = 3000
    throughput            = 125
    volume_size           = 50
    volume_type           = "gp3"
  }

  source_dest_check      = true
  subnet_id              = aws_subnet.eficar_window_subnet_public1_ap_northeast_2a.id
  tenancy                = aws_vpc.eficar_eks_vpc.instance_tenancy
  vpc_security_group_ids = [aws_security_group.sg_0b466c9dbe4f1a6ab.id]
}

resource "aws_instance" "_be__eficar_window_server" {
  tags = {
    Name = "[BE] eficar-window-server"
  }

  tags_all = {
    Name = "[BE] eficar-window-server"
  }

  ami                         = "ami-0065e43fd5c9a2dd5"
  associate_public_ip_address = true
  availability_zone           = "ap-northeast-2a"
  capacity_reservation_specification {
    capacity_reservation_preference = "open"
  }

  credit_specification {
    cpu_credits = "unlimited"
  }

  ebs_optimized                        = true
  instance_initiated_shutdown_behavior = "stop"
  instance_type                        = "t3.xlarge"
  key_name                             = aws_key_pair.eficar_key.id
  metadata_options {
    http_endpoint               = "enabled"
    http_put_response_hop_limit = 2
    http_tokens                 = "required"
    instance_metadata_tags      = "disabled"
  }

  private_ip = "10.0.12.164"
  root_block_device {
    delete_on_termination = true
    iops                  = 3000
    throughput            = 125
    volume_size           = 200
    volume_type           = "gp3"
  }

  source_dest_check      = true
  subnet_id              = aws_subnet.eficar_window_subnet_public1_ap_northeast_2a.id
  tenancy                = aws_vpc.eficar_eks_vpc.instance_tenancy
  vpc_security_group_ids = [aws_security_group.sg_0c5935a2f1875aef7.id]
}

resource "aws_instance" "_be__efichub_server" {
  tags = {
    Name = "[BE] efichub-server"
  }

  tags_all = {
    Name = "[BE] efichub-server"
  }

  ami                         = "ami-05a7f3469a7653972"
  associate_public_ip_address = true
  availability_zone           = "ap-northeast-2a"
  capacity_reservation_specification {
    capacity_reservation_preference = "open"
  }

  credit_specification {
    cpu_credits = "unlimited"
  }

  ebs_optimized                        = true
  instance_initiated_shutdown_behavior = "stop"
  instance_type                        = "t3.medium"
  key_name                             = aws_key_pair.eficar_key.id
  metadata_options {
    http_endpoint               = "enabled"
    http_put_response_hop_limit = 2
    http_tokens                 = "required"
    instance_metadata_tags      = "disabled"
  }

  private_ip = "10.0.4.32"
  root_block_device {
    delete_on_termination = true
    iops                  = 3000
    throughput            = 125
    volume_size           = 30
    volume_type           = "gp3"
  }

  source_dest_check      = true
  subnet_id              = aws_subnet.eficar_window_subnet_public1_ap_northeast_2a.id
  tenancy                = aws_vpc.eficar_eks_vpc.instance_tenancy
  vpc_security_group_ids = [aws_security_group.sg_011871c96e3a7a06d.id]
}

resource "aws_instance" "_eks_" {
  tags = {
    Name                                       = "[EKS]"
    "eks:cluster-name"                         = "EFICAR-CLUSTER"
    "eks:nodegroup-name"                       = aws_iam_role.eficar_node_group.name
    "k8s.io/cluster-autoscaler/EFICAR-CLUSTER" = "owned"
    "k8s.io/cluster-autoscaler/enabled"        = "true"
    "kubernetes.io/cluster/EFICAR-CLUSTER"     = "owned"
  }

  tags_all = {
    Name                                       = "[EKS]"
    "eks:cluster-name"                         = "EFICAR-CLUSTER"
    "eks:nodegroup-name"                       = "EFICAR-NODE-GROUP"
    "k8s.io/cluster-autoscaler/EFICAR-CLUSTER" = "owned"
    "k8s.io/cluster-autoscaler/enabled"        = "true"
    "kubernetes.io/cluster/EFICAR-CLUSTER"     = "owned"
  }

  ami               = "ami-0d8d45ac56718bf70"
  availability_zone = aws_db_instance.eficar_develop.availability_zone
  capacity_reservation_specification {
    capacity_reservation_preference = "open"
  }

  credit_specification {
    cpu_credits = "unlimited"
  }

  iam_instance_profile                 = aws_iam_instance_profile.eks_70c8f4bc_971d_c3b2_7fe0_d44be7826f0b.id
  instance_initiated_shutdown_behavior = "stop"
  instance_type                        = "t3.large"
  key_name                             = aws_key_pair.eficar_key.id
  launch_template {
    id = aws_launch_template.lt_0da9aa704cb39abcb.id
    version = "3"
  }

  metadata_options {
    http_endpoint               = "enabled"
    http_put_response_hop_limit = 2
    http_tokens                 = "optional"
    instance_metadata_tags      = "disabled"
  }

  private_ip = "198.168.40.112"
  root_block_device {
    delete_on_termination = true
    iops                  = 150
    volume_size           = 50
    volume_type           = "gp2"
  }

  secondary_private_ips  = ["198.168.40.38", "198.168.40.39", "198.168.40.186", "198.168.40.51", "198.168.40.13", "198.168.40.12", "198.168.40.131", "198.168.40.191", "198.168.40.57", "198.168.40.76", "198.168.40.152"]
  source_dest_check      = true
  subnet_id              = aws_subnet.eficar_private_eks.id
  tenancy                = "default"
  user_data              = "a7f4b0784981c49f6fd88cfd07063060d2d3ac65"
  vpc_security_group_ids = [aws_security_group.sg_03953694db39c4aaa.id, aws_security_group.eks_cluster_sg_eficar_cluster_1745541113.id]
}

resource "aws_instance" "_fe__admin_prod" {
  tags = {
    Name = "[FE] admin-prod"
  }

  tags_all = {
    Name = "[FE] admin-prod"
  }

  ami                         = "ami-0b818a04bc9c2133c"
  associate_public_ip_address = true
  availability_zone           = "ap-northeast-2a"
  capacity_reservation_specification {
    capacity_reservation_preference = "open"
  }

  ebs_optimized                        = true
  instance_initiated_shutdown_behavior = "stop"
  instance_type                        = "m5.large"
  key_name                             = aws_key_pair.eficar_ssh_key.id
  metadata_options {
    http_endpoint               = "enabled"
    http_put_response_hop_limit = 2
    http_tokens                 = "required"
    instance_metadata_tags      = "disabled"
  }

  private_ip = "10.0.4.222"
  root_block_device {
    delete_on_termination = true
    iops                  = 3000
    throughput            = 125
    volume_size           = 100
    volume_type           = "gp3"
  }

  source_dest_check      = true
  subnet_id              = aws_subnet.eficar_window_subnet_public1_ap_northeast_2a.id
  tenancy                = aws_vpc.eficar_eks_vpc.instance_tenancy
  vpc_security_group_ids = [aws_security_group.sg_0f554c7f4b9af1209.id]
}

resource "aws_instance" "_fe__aos_parts_mall" {
  tags = {
    Name = "[FE] aos-parts-mall"
  }

  tags_all = {
    Name = "[FE] aos-parts-mall"
  }

  ami                         = "ami-04fcc2023d6e37430"
  associate_public_ip_address = true
  availability_zone           = "ap-northeast-2a"
  capacity_reservation_specification {
    capacity_reservation_preference = "open"
  }

  ebs_block_device {
    delete_on_termination = false
    device_name           = "/dev/sdb"
    iops                  = 3000
    throughput            = 125
    volume_size           = 25
    volume_type           = "gp3"
  }

  ebs_optimized                        = true
  instance_initiated_shutdown_behavior = "stop"
  instance_type                        = "m5.large"
  key_name                             = aws_key_pair.eficar_key.id
  metadata_options {
    http_endpoint               = "enabled"
    http_put_response_hop_limit = 2
    http_tokens                 = "required"
    instance_metadata_tags      = "disabled"
  }

  private_ip = "10.0.3.207"
  root_block_device {
    delete_on_termination = true
    iops                  = 3000
    throughput            = 125
    volume_size           = 25
    volume_type           = "gp3"
  }

  source_dest_check      = true
  subnet_id              = aws_subnet.eficar_window_subnet_public1_ap_northeast_2a.id
  tenancy                = aws_vpc.eficar_eks_vpc.instance_tenancy
  vpc_security_group_ids = [aws_security_group.sg_0f554c7f4b9af1209.id]
}

resource "aws_instance" "_fe__efic_connect" {
  tags = {
    Name = "[FE] efic-connect"
  }

  tags_all = {
    Name = "[FE] efic-connect"
  }

  ami                         = "ami-03fd85ef2fae79c05"
  associate_public_ip_address = true
  availability_zone           = "ap-northeast-2a"
  capacity_reservation_specification {
    capacity_reservation_preference = "open"
  }

  ebs_optimized                        = true
  instance_initiated_shutdown_behavior = "stop"
  instance_type                        = "m5.large"
  key_name                             = aws_key_pair.eficar_ssh_key.id
  metadata_options {
    http_endpoint               = "enabled"
    http_put_response_hop_limit = 2
    http_tokens                 = "required"
    instance_metadata_tags      = "disabled"
  }

  private_ip = aws_eip.eipalloc_015a6384c5ab6fdb3.private_ip
  root_block_device {
    delete_on_termination = true
    iops                  = 3000
    throughput            = 125
    volume_size           = 100
    volume_type           = "gp3"
  }

  source_dest_check      = true
  subnet_id              = aws_subnet.eficar_window_subnet_public1_ap_northeast_2a.id
  tenancy                = aws_vpc.eficar_eks_vpc.instance_tenancy
  vpc_security_group_ids = [aws_security_group.sg_0f554c7f4b9af1209.id]
}

resource "aws_instance" "_fe__eficar_home" {
  tags = {
    Name = "[FE] eficar-home"
  }

  tags_all = {
    Name = "[FE] eficar-home"
  }

  ami                         = "ami-03fd85ef2fae79c05"
  associate_public_ip_address = true
  availability_zone           = "ap-northeast-2a"
  capacity_reservation_specification {
    capacity_reservation_preference = "open"
  }

  ebs_optimized                        = true
  instance_initiated_shutdown_behavior = "stop"
  instance_type                        = "m5.large"
  key_name                             = aws_key_pair.eficar_ssh_key.id
  metadata_options {
    http_endpoint               = "enabled"
    http_put_response_hop_limit = 2
    http_tokens                 = "required"
    instance_metadata_tags      = "disabled"
  }

  private_ip = "10.0.12.38"
  root_block_device {
    delete_on_termination = true
    iops                  = 3000
    throughput            = 125
    volume_size           = 50
    volume_type           = "gp3"
  }

  source_dest_check      = true
  subnet_id              = aws_subnet.eficar_window_subnet_public1_ap_northeast_2a.id
  tenancy                = aws_vpc.eficar_eks_vpc.instance_tenancy
  vpc_security_group_ids = [aws_security_group.sg_0f554c7f4b9af1209.id]
}

resource "aws_instance" "_fe__efichub_client" {
  tags = {
    Name = "[FE] efichub-client"
  }

  tags_all = {
    Name = "[FE] efichub-client"
  }

  ami                         = "ami-0b818a04bc9c2133c"
  associate_public_ip_address = true
  availability_zone           = "ap-northeast-2a"
  capacity_reservation_specification {
    capacity_reservation_preference = "open"
  }

  ebs_optimized                        = true
  instance_initiated_shutdown_behavior = "stop"
  instance_type                        = "m5.large"
  key_name                             = aws_key_pair.eficar_ssh_key.id
  metadata_options {
    http_endpoint               = "enabled"
    http_put_response_hop_limit = 2
    http_tokens                 = "required"
    instance_metadata_tags      = "disabled"
  }

  private_ip = "10.0.5.78"
  root_block_device {
    delete_on_termination = true
    iops                  = 3000
    throughput            = 125
    volume_size           = 100
    volume_type           = "gp3"
  }

  source_dest_check      = true
  subnet_id              = aws_subnet.eficar_window_subnet_public1_ap_northeast_2a.id
  tenancy                = aws_vpc.eficar_eks_vpc.instance_tenancy
  vpc_security_group_ids = [aws_security_group.sg_0f554c7f4b9af1209.id]
}

resource "aws_instance" "_fe__expected_parts" {
  tags = {
    Name = "[FE] expected-parts"
  }

  tags_all = {
    Name = "[FE] expected-parts"
  }

  ami                         = "ami-0b818a04bc9c2133c"
  associate_public_ip_address = true
  availability_zone           = "ap-northeast-2a"
  capacity_reservation_specification {
    capacity_reservation_preference = "open"
  }

  ebs_optimized                        = true
  instance_initiated_shutdown_behavior = "stop"
  instance_type                        = "m5.large"
  key_name                             = aws_key_pair.eficar_ssh_key.id
  metadata_options {
    http_endpoint               = "enabled"
    http_put_response_hop_limit = 2
    http_tokens                 = "required"
    instance_metadata_tags      = "disabled"
  }

  private_ip = "10.0.2.63"
  root_block_device {
    delete_on_termination = true
    iops                  = 3000
    throughput            = 125
    volume_size           = 50
    volume_type           = "gp3"
  }

  source_dest_check      = true
  subnet_id              = aws_subnet.eficar_window_subnet_public1_ap_northeast_2a.id
  tenancy                = aws_vpc.eficar_eks_vpc.instance_tenancy
  vpc_security_group_ids = [aws_security_group.sg_0f554c7f4b9af1209.id]
}

resource "aws_instance" "_infra__eficar_jenkins_server" {
  tags = {
    Name = "[INFRA] eficar-jenkins-server"
  }

  tags_all = {
    Name = "[INFRA] eficar-jenkins-server"
  }

  ami                         = "ami-05a7f3469a7653972"
  associate_public_ip_address = true
  availability_zone           = "ap-northeast-2a"
  capacity_reservation_specification {
    capacity_reservation_preference = "open"
  }

  credit_specification {
    cpu_credits = "unlimited"
  }

  ebs_optimized                        = true
  instance_initiated_shutdown_behavior = "stop"
  instance_type                        = "t3.large"
  key_name                             = aws_key_pair.eficar_key.id
  metadata_options {
    http_endpoint               = "enabled"
    http_put_response_hop_limit = 2
    http_tokens                 = "required"
    instance_metadata_tags      = "disabled"
  }

  private_ip = "10.0.1.226"
  root_block_device {
    delete_on_termination = true
    iops                  = 3000
    throughput            = 125
    volume_size           = 100
    volume_type           = "gp3"
  }

  source_dest_check      = true
  subnet_id              = aws_subnet.eficar_window_subnet_public1_ap_northeast_2a.id
  tenancy                = aws_vpc.eficar_eks_vpc.instance_tenancy
  vpc_security_group_ids = [aws_security_group.sg_002859b6be6a77a51.id]
}

resource "aws_instance" "_intern__lee_dong_hyun" {
  tags = {
    Name = "[INTERN] LEE-DONG-HYUN"
  }

  tags_all = {
    Name = "[INTERN] LEE-DONG-HYUN"
  }

  ami                         = "ami-08a4fd517a4872931"
  associate_public_ip_address = true
  availability_zone           = "ap-northeast-2a"
  capacity_reservation_specification {
    capacity_reservation_preference = "open"
  }

  credit_specification {
    cpu_credits = "unlimited"
  }

  ebs_optimized                        = true
  instance_initiated_shutdown_behavior = "stop"
  instance_type                        = "t3.large"
  key_name                             = aws_key_pair.eficar_inter_key.id
  metadata_options {
    http_endpoint               = "enabled"
    http_put_response_hop_limit = 2
    http_tokens                 = "required"
    instance_metadata_tags      = "disabled"
  }

  private_ip = "10.0.10.193"
  root_block_device {
    delete_on_termination = true
    iops                  = 3000
    throughput            = 125
    volume_size           = 50
    volume_type           = "gp3"
  }

  source_dest_check      = true
  subnet_id              = aws_subnet.eficar_window_subnet_public1_ap_northeast_2a.id
  tenancy                = aws_vpc.eficar_eks_vpc.instance_tenancy
  vpc_security_group_ids = [aws_security_group.sg_00d9823f8e4f86de3.id]
}

resource "aws_instance" "_intern__park_jun_ha" {
  tags = {
    Name = "[INTERN] PARK-JUN-HA"
  }

  tags_all = {
    Name = "[INTERN] PARK-JUN-HA"
  }

  ami                         = "ami-08a4fd517a4872931"
  associate_public_ip_address = true
  availability_zone           = "ap-northeast-2a"
  capacity_reservation_specification {
    capacity_reservation_preference = "open"
  }

  credit_specification {
    cpu_credits = "unlimited"
  }

  ebs_optimized                        = true
  instance_initiated_shutdown_behavior = "stop"
  instance_type                        = "t3.large"
  key_name                             = aws_key_pair.eficar_inter_key.id
  metadata_options {
    http_endpoint               = "enabled"
    http_put_response_hop_limit = 2
    http_tokens                 = "required"
    instance_metadata_tags      = "disabled"
  }

  private_ip = "10.0.6.147"
  root_block_device {
    delete_on_termination = true
    iops                  = 3000
    throughput            = 125
    volume_size           = 50
    volume_type           = "gp3"
  }

  source_dest_check      = true
  subnet_id              = aws_subnet.eficar_window_subnet_public1_ap_northeast_2a.id
  tenancy                = aws_vpc.eficar_eks_vpc.instance_tenancy
  vpc_security_group_ids = [aws_security_group.sg_00d9823f8e4f86de3.id]
}

resource "aws_instance" "_intern__son_hyun_bin" {
  tags = {
    Name = "[INTERN] SON-HYUN-BIN"
  }

  tags_all = {
    Name = "[INTERN] SON-HYUN-BIN"
  }

  ami                         = "ami-08a4fd517a4872931"
  associate_public_ip_address = true
  availability_zone           = "ap-northeast-2a"
  capacity_reservation_specification {
    capacity_reservation_preference = "open"
  }

  credit_specification {
    cpu_credits = "unlimited"
  }

  ebs_optimized                        = true
  instance_initiated_shutdown_behavior = "stop"
  instance_type                        = "t3.large"
  key_name                             = aws_key_pair.eficar_inter_key.key_name
  metadata_options {
    http_endpoint               = "enabled"
    http_put_response_hop_limit = 2
    http_tokens                 = "required"
    instance_metadata_tags      = "disabled"
  }

  private_ip = "10.0.6.244"
  root_block_device {
    delete_on_termination = true
    iops                  = 3000
    throughput            = 125
    volume_size           = 50
    volume_type           = "gp3"
  }

  source_dest_check      = true
  subnet_id              = aws_subnet.eficar_window_subnet_public1_ap_northeast_2a.id
  tenancy                = aws_vpc.eficar_eks_vpc.instance_tenancy
  vpc_security_group_ids = [aws_security_group.sg_00d9823f8e4f86de3.id]
}

resource "aws_instance" "_test__efic_connect" {
  tags = {
    Name = "[TEST] efic-connect"
  }

  tags_all = {
    Name = "[TEST] efic-connect"
  }

  ami                         = "ami-0130d8d35bcd2d433"
  associate_public_ip_address = true
  availability_zone           = "ap-northeast-2a"
  capacity_reservation_specification {
    capacity_reservation_preference = "open"
  }

  credit_specification {
    cpu_credits = "unlimited"
  }

  ebs_optimized                        = true
  instance_initiated_shutdown_behavior = "stop"
  instance_type                        = "t3.large"
  key_name                             = aws_key_pair.eficar_key.key_name
  metadata_options {
    http_endpoint               = "enabled"
    http_put_response_hop_limit = 2
    http_tokens                 = "required"
    instance_metadata_tags      = "disabled"
  }

  private_ip = aws_eip.eipalloc_0f18b3c6bba4496c8.private_ip
  root_block_device {
    delete_on_termination = true
    iops                  = 3000
    throughput            = 125
    volume_size           = 100
    volume_type           = "gp3"
  }

  source_dest_check      = true
  subnet_id              = aws_subnet.eficar_window_subnet_public1_ap_northeast_2a.id
  tenancy                = aws_vpc.eficar_eks_vpc.instance_tenancy
  vpc_security_group_ids = [aws_security_group.sg_08ce6ed570aa5170a.id]
}

resource "aws_instance" "eficar_bastion_host" {
  tags = {
    Name = "EFICAR-BASTION-HOST"
  }

  tags_all = {
    Name = "EFICAR-BASTION-HOST"
  }

  ami                         = "ami-008d41dbe16db6778"
  associate_public_ip_address = true
  availability_zone           = aws_db_instance.eficar_develop.availability_zone
  capacity_reservation_specification {
    capacity_reservation_preference = "open"
  }


  credit_specification {
    cpu_credits = "unlimited"
  }

  ebs_optimized                        = true
  iam_instance_profile                 = aws_iam_instance_profile.ec2_ssm_role.id
  instance_initiated_shutdown_behavior = "stop"
  instance_type                        = "t3.micro"
  key_name                             = aws_key_pair.eficar_key.id
  metadata_options {
    http_endpoint               = "enabled"
    http_put_response_hop_limit = 2
    http_tokens                 = "required"
    instance_metadata_tags      = "disabled"
  }

  private_ip = "198.168.20.113"
  root_block_device {
    delete_on_termination = true
    iops                  = 100
    volume_size           = 8
    volume_type           = "gp2"
  }

  source_dest_check      = true
  subnet_id              = aws_subnet.eficar_pub_bastion.id
  tenancy                = aws_vpc.eficar_eks_vpc.instance_tenancy
  vpc_security_group_ids = [aws_security_group.sg_0c37c595bca62803e.id]
}

resource "aws_instance" "eficar_metabase_server" {
  tags = {
    Name = "eficar-metabase-server"
  }

  tags_all = {
    Name = "eficar-metabase-server"
  }

  ami                         = "ami-04d25ae66444b2b10"
  associate_public_ip_address = true
  availability_zone           = aws_db_instance.eficar_prod.availability_zone
  capacity_reservation_specification {
    capacity_reservation_preference = "open"
  }

  
  credit_specification {
    cpu_credits = "unlimited"
  }

  iam_instance_profile                 = aws_iam_instance_profile.ec2_ssm_role.id
  instance_initiated_shutdown_behavior = "stop"
  instance_type                        = "t3.small"
  metadata_options {
    http_endpoint               = "enabled"
    http_put_response_hop_limit = 1
    http_tokens                 = "optional"
    instance_metadata_tags      = "disabled"
  }

  private_ip = "198.168.60.58"
  root_block_device {
    delete_on_termination = true
    iops                  = 100
    volume_size           = 8
    volume_type           = "gp2"
  }

  source_dest_check      = true
  subnet_id              = aws_subnet.eficar_pub_sub.id
  tenancy                = aws_vpc.eficar_eks_vpc.instance_tenancy
  user_data              = "5a627fe07337ddd889a57eb7b086b6d12a4c87ca"
  vpc_security_group_ids = [aws_security_group.sg_0046f3382fb5bec3d.id]
}

resource "aws_instance" "eficar_rag_server" {
  tags = {
    Name = "EFICAR-RAG-SERVER"
  }

  tags_all = {
    Name = "EFICAR-RAG-SERVER"
  }

  ami                         = "ami-0d488f009fe3018cd"
  associate_public_ip_address = true
  availability_zone           = "ap-northeast-2a"
  capacity_reservation_specification {
    capacity_reservation_preference = "open"
  }

  credit_specification {
    cpu_credits = "unlimited"
  }

  ebs_optimized                        = true
  iam_instance_profile                 = aws_iam_instance_profile.ec2_ssm_role.id
  instance_initiated_shutdown_behavior = "stop"
  instance_type                        = "t3a.xlarge"
  key_name                             = aws_key_pair.eficar_key.id
  metadata_options {
    http_endpoint               = "enabled"
    http_put_response_hop_limit = 2
    http_tokens                 = "required"
    instance_metadata_tags      = "disabled"
  }

  private_ip = "10.0.3.129"
  root_block_device {
    delete_on_termination = true
    iops                  = 3000
    throughput            = 125
    volume_size           = 100
    volume_type           = "gp3"
  }

  source_dest_check      = true
  subnet_id              = aws_subnet.eficar_window_subnet_public1_ap_northeast_2a.id
  tenancy                = aws_vpc.eficar_eks_vpc.instance_tenancy
  vpc_security_group_ids = [aws_security_group.sg_0eeb9cb621893f528.id]
}

resource "aws_instance" "fptdl" {
  tags = {
    Name                                       = "[EKS]"
    "eks:cluster-name"                         = aws_eks_cluster.eficar_cluster.id
    "eks:nodegroup-name"                       = aws_iam_role.eficar_node_group.name
    "k8s.io/cluster-autoscaler/EFICAR-CLUSTER" = "owned"
    "k8s.io/cluster-autoscaler/enabled"        = aws_vpc.eficar_eks_vpc.enable_dns_support
    "kubernetes.io/cluster/EFICAR-CLUSTER"     = "owned"
  }

  tags_all = {
    Name                                       = "[EKS]"
    "eks:cluster-name"                         = "EFICAR-CLUSTER"
    "eks:nodegroup-name"                       = "EFICAR-NODE-GROUP"
    "k8s.io/cluster-autoscaler/EFICAR-CLUSTER" = "owned"
    "k8s.io/cluster-autoscaler/enabled"        = "true"
    "kubernetes.io/cluster/EFICAR-CLUSTER"     = "owned"
  }

  ami               = "ami-0d8d45ac56718bf70"
  availability_zone = "ap-northeast-2a"
  capacity_reservation_specification {
    capacity_reservation_preference = "open"
  }

  credit_specification {
    cpu_credits = "unlimited"
  }

  iam_instance_profile                 = aws_iam_instance_profile.eks_70c8f4bc_971d_c3b2_7fe0_d44be7826f0b.id
  instance_initiated_shutdown_behavior = "stop"
  instance_type                        = "t3.large"
  key_name                             = aws_key_pair.eficar_key.key_name
  launch_template {
    id = aws_launch_template.lt_0da9aa704cb39abcb.id
    version = "3"
  }

  metadata_options {
    http_endpoint               = "enabled"
    http_put_response_hop_limit = 2
    http_tokens                 = "optional"
    instance_metadata_tags      = "disabled"
  }

  private_ip = "198.168.30.91"
  root_block_device {
    delete_on_termination = true
    iops                  = 150
    volume_size           = 50
    volume_type           = "gp2"
  }

  secondary_private_ips  = ["198.168.30.237", "198.168.30.225", "198.168.30.71", "198.168.30.20", "198.168.30.40", "198.168.30.22", "198.168.30.26", "198.168.30.148", "198.168.30.188", "198.168.30.150", "198.168.30.182"]
  source_dest_check      = true
  subnet_id              = aws_subnet.ZxWtq.id
  tenancy                = "default"
  user_data              = "a7f4b0784981c49f6fd88cfd07063060d2d3ac65"
  vpc_security_group_ids = [aws_security_group.sg_03953694db39c4aaa.id, aws_security_group.eks_cluster_sg_eficar_cluster_1745541113.id]
}

resource "aws_instance" "gkoQx" {
  tags = {
    Name                                       = "[EKS]"
    "eks:cluster-name"                         = aws_eks_cluster.eficar_cluster.id
    "eks:nodegroup-name"                       = "EFICAR-PRODUCTION-GROUP"
    "k8s.io/cluster-autoscaler/EFICAR-CLUSTER" = "owned"
    "k8s.io/cluster-autoscaler/enabled"        = aws_vpc.eficar_eks_vpc.enable_dns_support
    "kubernetes.io/cluster/EFICAR-CLUSTER"     = "owned"
  }

  tags_all = {
    Name                                       = "[EKS]"
    "eks:cluster-name"                         = "EFICAR-CLUSTER"
    "eks:nodegroup-name"                       = "EFICAR-PRODUCTION-GROUP"
    "k8s.io/cluster-autoscaler/EFICAR-CLUSTER" = "owned"
    "k8s.io/cluster-autoscaler/enabled"        = "true"
    "kubernetes.io/cluster/EFICAR-CLUSTER"     = "owned"
  }

  ami               = "ami-0607f8c9309a68c95"
  availability_zone = aws_db_instance.eficar_develop.availability_zone
  capacity_reservation_specification {
    capacity_reservation_preference = "open"
  }

  credit_specification {
    cpu_credits = "unlimited"
  }

  ebs_block_device {
    tags = {
      CSIVolumeName                             = "pvc-c8d27c2d-3510-4f0f-a27e-929cc114a769"
      KubernetesCluster                         = "EFICAR-CLUSTER"
      Name                                      = "EFICAR-CLUSTER-dynamic-pvc-c8d27c2d-3510-4f0f-a27e-929cc114a769"
      "ebs.csi.aws.com/cluster"                 = "true"
      "kubernetes.io/cluster/EFICAR-CLUSTER"    = "owned"
      "kubernetes.io/created-for/pv/name"       = "pvc-c8d27c2d-3510-4f0f-a27e-929cc114a769"
      "kubernetes.io/created-for/pvc/name"      = "sentinel-data-redis-sentinel-node-2"
      "kubernetes.io/created-for/pvc/namespace" = "redis"
    }

    delete_on_termination = false
    device_name           = "/dev/xvdaa"
    iops                  = 100
    volume_size           = 1
    volume_type           = "gp2"
  }

  ebs_block_device {
    tags = {
      CSIVolumeName                             = "pvc-c5b3d378-9ed1-4f34-8525-958e19303aa0"
      KubernetesCluster                         = "EFICAR-CLUSTER"
      Name                                      = "EFICAR-CLUSTER-dynamic-pvc-c5b3d378-9ed1-4f34-8525-958e19303aa0"
      "ebs.csi.aws.com/cluster"                 = "true"
      "kubernetes.io/cluster/EFICAR-CLUSTER"    = "owned"
      "kubernetes.io/created-for/pv/name"       = "pvc-c5b3d378-9ed1-4f34-8525-958e19303aa0"
      "kubernetes.io/created-for/pvc/name"      = "redis-data-redis-sentinel-node-2"
      "kubernetes.io/created-for/pvc/namespace" = "redis"
    }

    delete_on_termination = false
    device_name           = "/dev/xvdab"
    iops                  = 100
    volume_size           = 8
    volume_type           = "gp2"
  }

  iam_instance_profile                 = aws_iam_instance_profile.eks_9aca5d19_8275_db04_a39c_1d33bad5fd20.id
  instance_initiated_shutdown_behavior = "stop"
  instance_type                        = "t3a.xlarge"
  launch_template {
    name = "eks-9aca5d19-8275-db04-a39c-1d33bad5fd20"
  }

  metadata_options {
    http_endpoint               = "enabled"
    http_put_response_hop_limit = 1
    http_tokens                 = "required"
    instance_metadata_tags      = "disabled"
  }

  private_ip = "198.168.40.129"
  root_block_device {
    delete_on_termination = true
    iops                  = 3000
    throughput            = 125
    volume_size           = 20
    volume_type           = "gp3"
  }

  secondary_private_ips  = ["198.168.40.79", "198.168.40.119", "198.168.40.40", "198.168.40.246", "198.168.40.254", "198.168.40.245", "198.168.40.235", "198.168.40.171", "198.168.40.56", "198.168.40.150", "198.168.40.14", "198.168.40.253", "198.168.40.142", "198.168.40.189"]
  source_dest_check      = true
  subnet_id              = aws_subnet.eficar_private_eks.id
  tenancy                = "default"
  user_data              = "0830456e15b732db273142753844bcce529f18ae"
  vpc_security_group_ids = [aws_security_group.eks_cluster_sg_eficar_cluster_1745541113.id]
}

resource "aws_instance" "jdrNY" {
  tags = {
    Name                                       = "[EKS]"
    "eks:cluster-name"                         = "EFICAR-CLUSTER"
    "eks:nodegroup-name"                       = "EFICAR-NODE-GROUP"
    "k8s.io/cluster-autoscaler/EFICAR-CLUSTER" = "owned"
    "k8s.io/cluster-autoscaler/enabled"        = "true"
    "kubernetes.io/cluster/EFICAR-CLUSTER"     = "owned"
  }

  tags_all = {
    Name                                       = "[EKS]"
    "eks:cluster-name"                         = aws_eks_cluster.eficar_cluster.id
    "eks:nodegroup-name"                       = aws_iam_role.eficar_node_group.name
    "k8s.io/cluster-autoscaler/EFICAR-CLUSTER" = "owned"
    "k8s.io/cluster-autoscaler/enabled"        = aws_vpc.eficar_eks_vpc.enable_dns_support
    "kubernetes.io/cluster/EFICAR-CLUSTER"     = "owned"
  }

  ami               = "ami-0d8d45ac56718bf70"
  availability_zone = aws_db_instance.eficar_prod.availability_zone
  capacity_reservation_specification {
    capacity_reservation_preference = "open"
  }

  credit_specification {
    cpu_credits = "unlimited"
  }

  ebs_block_device {
    tags = {
      CSIVolumeName                             = "pvc-bebb767c-ad46-42ad-9c0e-ab0303f2e63a"
      KubernetesCluster                         = "EFICAR-CLUSTER"
      Name                                      = "EFICAR-CLUSTER-dynamic-pvc-bebb767c-ad46-42ad-9c0e-ab0303f2e63a"
      "ebs.csi.aws.com/cluster"                 = "true"
      "kubernetes.io/cluster/EFICAR-CLUSTER"    = "owned"
      "kubernetes.io/created-for/pv/name"       = "pvc-bebb767c-ad46-42ad-9c0e-ab0303f2e63a"
      "kubernetes.io/created-for/pvc/name"      = "sentinel-data-redis-sentinel-node-1"
      "kubernetes.io/created-for/pvc/namespace" = "redis"
    }

    delete_on_termination = false
    device_name           = "/dev/xvdaa"
    iops                  = 100
    volume_size           = 1
    volume_type           = "gp2"
  }

  ebs_block_device {
    tags = {
      CSIVolumeName                             = "pvc-212ad935-a7fe-4e42-8ae1-a0f8f3b7dbf4"
      KubernetesCluster                         = "EFICAR-CLUSTER"
      Name                                      = "EFICAR-CLUSTER-dynamic-pvc-212ad935-a7fe-4e42-8ae1-a0f8f3b7dbf4"
      "ebs.csi.aws.com/cluster"                 = "true"
      "kubernetes.io/cluster/EFICAR-CLUSTER"    = "owned"
      "kubernetes.io/created-for/pv/name"       = "pvc-212ad935-a7fe-4e42-8ae1-a0f8f3b7dbf4"
      "kubernetes.io/created-for/pvc/name"      = "redis-data-redis-sentinel-node-1"
      "kubernetes.io/created-for/pvc/namespace" = "redis"
    }

    delete_on_termination = false
    device_name           = "/dev/xvdab"
    iops                  = 100
    volume_size           = 8
    volume_type           = "gp2"
  }

  iam_instance_profile                 = aws_iam_instance_profile.eks_70c8f4bc_971d_c3b2_7fe0_d44be7826f0b.id
  instance_initiated_shutdown_behavior = "stop"
  instance_type                        = "t3.large"
  key_name                             = aws_key_pair.eficar_key.key_name
  launch_template {
    id = aws_launch_template.lt_0da9aa704cb39abcb.id
    version = "3"
  }

  metadata_options {
    http_endpoint               = "enabled"
    http_put_response_hop_limit = 2
    http_tokens                 = "optional"
    instance_metadata_tags      = "disabled"
  }

  private_ip = "198.168.50.242"
  root_block_device {
    delete_on_termination = true
    iops                  = 150
    volume_size           = 50
    volume_type           = "gp2"
  }

  secondary_private_ips  = ["198.168.50.220", "198.168.50.241", "198.168.50.120", "198.168.50.78", "198.168.50.48", "198.168.50.168", "198.168.50.5", "198.168.50.125", "198.168.50.135", "198.168.50.34", "198.168.50.147"]
  source_dest_check      = true
  subnet_id              = aws_subnet.GlodT.id
  tenancy                = "default"
  user_data              = "a7f4b0784981c49f6fd88cfd07063060d2d3ac65"
  vpc_security_group_ids = [aws_security_group.sg_03953694db39c4aaa.id, aws_security_group.eks_cluster_sg_eficar_cluster_1745541113.id]
}

resource "aws_instance" "wCwEI" {
  tags = {
    Name                                       = "[EKS]"
    "eks:cluster-name"                         = aws_eks_cluster.eficar_cluster.id
    "eks:nodegroup-name"                       = "EFICAR-PRODUCTION-GROUP"
    "k8s.io/cluster-autoscaler/EFICAR-CLUSTER" = "owned"
    "k8s.io/cluster-autoscaler/enabled"        = aws_vpc.eficar_eks_vpc.enable_dns_support
    "kubernetes.io/cluster/EFICAR-CLUSTER"     = "owned"
  }

  tags_all = {
    Name                                       = "[EKS]"
    "eks:cluster-name"                         = "EFICAR-CLUSTER"
    "eks:nodegroup-name"                       = "EFICAR-PRODUCTION-GROUP"
    "k8s.io/cluster-autoscaler/EFICAR-CLUSTER" = "owned"
    "k8s.io/cluster-autoscaler/enabled"        = "true"
    "kubernetes.io/cluster/EFICAR-CLUSTER"     = "owned"
  }

  ami               = "ami-0607f8c9309a68c95"
  availability_zone = "ap-northeast-2a"
  capacity_reservation_specification {
    capacity_reservation_preference = "open"
  }

  credit_specification {
    cpu_credits = "unlimited"
  }

  ebs_block_device {
    tags = {
      CSIVolumeName                             = "pvc-3de50545-928b-492b-979e-97aadf31315f"
      KubernetesCluster                         = "EFICAR-CLUSTER"
      Name                                      = "EFICAR-CLUSTER-dynamic-pvc-3de50545-928b-492b-979e-97aadf31315f"
      "ebs.csi.aws.com/cluster"                 = "true"
      "kubernetes.io/cluster/EFICAR-CLUSTER"    = "owned"
      "kubernetes.io/created-for/pv/name"       = "pvc-3de50545-928b-492b-979e-97aadf31315f"
      "kubernetes.io/created-for/pvc/name"      = "redis-data-redis-sentinel-node-0"
      "kubernetes.io/created-for/pvc/namespace" = "redis"
    }

    delete_on_termination = false
    device_name           = "/dev/xvdaa"
    iops                  = 100
    volume_size           = 8
    volume_type           = "gp2"
  }

  ebs_block_device {
    tags = {
      CSIVolumeName                             = "pvc-3305a713-a727-40e6-8ab5-a79e30fb9d5c"
      KubernetesCluster                         = "EFICAR-CLUSTER"
      Name                                      = "EFICAR-CLUSTER-dynamic-pvc-3305a713-a727-40e6-8ab5-a79e30fb9d5c"
      "ebs.csi.aws.com/cluster"                 = "true"
      "kubernetes.io/cluster/EFICAR-CLUSTER"    = "owned"
      "kubernetes.io/created-for/pv/name"       = "pvc-3305a713-a727-40e6-8ab5-a79e30fb9d5c"
      "kubernetes.io/created-for/pvc/name"      = "sentinel-data-redis-sentinel-node-0"
      "kubernetes.io/created-for/pvc/namespace" = "redis"
    }

    delete_on_termination = false
    device_name           = "/dev/xvdab"
    iops                  = 100
    volume_size           = 1
    volume_type           = "gp2"
  }

  iam_instance_profile                 = aws_iam_instance_profile.eks_9aca5d19_8275_db04_a39c_1d33bad5fd20.id
  instance_initiated_shutdown_behavior = "stop"
  instance_type                        = "t3a.xlarge"
  launch_template {
    id = aws_launch_template.lt_081fedbedfdf28c3b.id
  }

  metadata_options {
    http_endpoint               = "enabled"
    http_put_response_hop_limit = 1
    http_tokens                 = "required"
    instance_metadata_tags      = "disabled"
  }

  private_ip = "198.168.30.190"
  root_block_device {
    delete_on_termination = true
    iops                  = 3000
    throughput            = 125
    volume_size           = 20
    volume_type           = "gp3"
  }

  secondary_private_ips  = ["198.168.30.222", "198.168.30.116", "198.168.30.69", "198.168.30.88", "198.168.30.105", "198.168.30.11", "198.168.30.82", "198.168.30.52", "198.168.30.238", "198.168.30.159", "198.168.30.77", "198.168.30.211", "198.168.30.151", "198.168.30.203"]
  source_dest_check      = true
  subnet_id              = aws_subnet.ZxWtq.id
  tenancy                = "default"
  user_data              = "0830456e15b732db273142753844bcce529f18ae"
  vpc_security_group_ids = [aws_security_group.eks_cluster_sg_eficar_cluster_1745541113.id]
}

resource "aws_key_pair" "eficar_admin_next_app_key" {
  key_name   = "eficar-admin-next-app-key"
  public_key = ""
}

resource "aws_key_pair" "eficar_inter_key" {
  key_name   = "eficar-inter-key"
  public_key = ""
}

resource "aws_key_pair" "eficar_key" {
  key_name   = "eficar-key"
  public_key = ""
}

resource "aws_key_pair" "eficar_ssh_key" {
  key_name   = "eficar-ssh-key"
  public_key = ""
}


resource "aws_iam_access_key" "akia4mi2j2zk3637mkna" {
  status = "Active"
  user   = aws_iam_user.eficar_estimate_image_tmp_bucket_user.id
}

resource "aws_iam_access_key" "akia4mi2j2zk4mggknsa" {
  status = "Active"
  user   = aws_iam_user.reverse_terraforming.id
}

resource "aws_iam_access_key" "akia4mi2j2zk5qr7246q" {
  status = "Active"
  user   = aws_iam_user.harryhyunbin.name
}

resource "aws_iam_access_key" "akia4mi2j2zkr6yasmfx" {
  status = "Active"
  user   = aws_iam_user.gmlim7794.name
}

resource "aws_iam_access_key" "akia4mi2j2zks2oc2lze" {
  status = "Active"
  user   = aws_iam_user.jslee8148.name
}

resource "aws_iam_access_key" "akia4mi2j2zkwcahurby" {
  status = "Active"
  user   = aws_iam_user.fe_git_action.id
}

resource "aws_iam_access_key" "akia4mi2j2zkwf4sas7i" {
  status = "Active"
  user   = aws_iam_user.dowork0711.name
}

resource "aws_iam_access_key" "akia4mi2j2zkws6wotwd" {
  status = "Active"
  user   = aws_iam_user.gmlim7794.name
}

resource "aws_iam_access_key" "akia4mi2j2zkxo5oksi4" {
  status = "Active"
  user   = aws_iam_user.gilhwoan.name
}

resource "aws_iam_access_key" "akia4mi2j2zkydx6wwf3" {
  status = "Active"
  user   = aws_iam_user.eficar_estimate_file_tmp_bucket_user.name
}

resource "aws_iam_group" "eficar_developer" {
  name = "eficar_developer"
  path = aws_iam_policy.arn_aws_iam__850995566165_policy_eficar_loki_s3_role.path
}

resource "aws_iam_group" "git_action" {
  name = "git-action"
  path = aws_iam_policy.arn_aws_iam__850995566165_policy_eficar_loki_s3_role.path
}

resource "aws_iam_group_membership" "eficar_developer" {
  group = "eficar_developer"
  name  = ""
  users = [aws_iam_user.ihcheong.id, aws_iam_user.choijh.id, aws_iam_user.harryhyunbin.id, aws_iam_user.dowork0711.id, aws_iam_user.jslee8148.id, aws_iam_user.gilhwoan.id, aws_iam_user.gmlim7794.id]
}

resource "aws_iam_group_membership" "git_action" {
  group = "git-action"
  name  = ""
  users = ["FE-git-action"]
}

resource "aws_iam_group_policy" "git_action_git_action" {
  group  = aws_iam_group.git_action.id
  name   = "git-action"
  policy = "{    \"Version\": \"2012-10-17\",    \"Statement\": [        {            \"Effect\": \"Allow\",            \"Action\": [                \"ec2:AuthorizeSecurityGroupIngress\",                \"ec2:RevokeSecurityGroupIngress\",                \"ec2:DescribeSecurityGroups\"            ],            \"Resource\": \"*\"        }    ]}"
}

resource "aws_iam_group_policy_attachment" "eficar_developer_arn_aws_iam__850995566165_policy_eficar_eks_user_policy" {
  group      = aws_iam_group.eficar_developer.id
  policy_arn = aws_iam_policy.arn_aws_iam__850995566165_policy_eficar_eks_user_policy.arn
}

resource "aws_iam_group_policy_attachment" "eficar_developer_arn_aws_iam__aws_policy_administratoraccess" {
  group      = aws_iam_group.eficar_developer.id
  policy_arn = "arn:aws:iam::aws:policy/AdministratorAccess"
}

resource "aws_iam_group_policy_attachment" "eficar_developer_arn_aws_iam__aws_policy_awsbillingconductorfullaccess" {
  group      = aws_iam_group.eficar_developer.id
  policy_arn = "arn:aws:iam::aws:policy/AWSBillingConductorFullAccess"
}

resource "aws_iam_group_policy_attachment" "eficar_developer_arn_aws_iam__aws_policy_costoptimizationhubadminaccess" {
  group      = aws_iam_group.eficar_developer.id
  policy_arn = "arn:aws:iam::aws:policy/CostOptimizationHubAdminAccess"
}

resource "aws_iam_instance_profile" "ec2_ssm_role" {
  name = "EC2-SSM-Role"
  path = aws_iam_policy.arn_aws_iam__850995566165_policy_eficar_loki_s3_role.path
  role = "EC2-SSM-Role"
}

resource "aws_iam_instance_profile" "eficar_node_group" {
  name = "EFICAR-NODE-GROUP"
  path = aws_iam_policy.arn_aws_iam__850995566165_policy_eficar_loki_s3_role.path
  role = "EFICAR-NODE-GROUP"
}

resource "aws_iam_instance_profile" "eks_70c8f4bc_971d_c3b2_7fe0_d44be7826f0b" {
  name = "eks-70c8f4bc-971d-c3b2-7fe0-d44be7826f0b"
  path = aws_iam_policy.arn_aws_iam__850995566165_policy_eficar_loki_s3_role.path
  role = aws_iam_role.eficar_node_group.id
}

resource "aws_iam_instance_profile" "eks_9aca5d19_8275_db04_a39c_1d33bad5fd20" {
  name = "eks-9aca5d19-8275-db04-a39c-1d33bad5fd20"
  path = aws_iam_policy.arn_aws_iam__850995566165_policy_eficar_loki_s3_role.path
  role = aws_iam_role.eficar_node_group.id
}

resource "aws_iam_instance_profile" "msa_eficar" {
  name = "msa-eficar"
  path = aws_iam_policy.arn_aws_iam__850995566165_policy_eficar_loki_s3_role.path
  role = "msa-eficar"
}

resource "aws_iam_openid_connect_provider" "arn_aws_iam__850995566165_oidc_provider_oidc_eks_ap_northeast_2_amazonaws_com_id_f21fb460853f6218c7f83797a4fb7abd" {
  client_id_list  = ["sts.amazonaws.com"]
  thumbprint_list = ["9e99a48a9960b14926bb7f3b02e22da2b0ab7280"]
  url             = "https://oidc.eks.ap-northeast-2.amazonaws.com/id/F21FB460853F6218C7F83797A4FB7ABD"
}

resource "aws_iam_policy" "arn_aws_iam__850995566165_policy_eficar_eks_user_policy" {
  description = "EFICAR-EKS-USER-POLICY"
  name        = "EFICAR-EKS-USER-POLICY"
  path        = "/"
  policy      = "{\"Statement\":[{\"Action\":\"eks:*\",\"Effect\":\"Allow\",\"Resource\":\"*\",\"Sid\":\"VisualEditor0\"}],\"Version\":\"2012-10-17\"}"
}

resource "aws_iam_policy" "arn_aws_iam__850995566165_policy_eficar_loadb_balancer_ctrl_role" {
  name   = aws_iam_role.eficar_loadb_balancer_ctrl_role.name
  path   = "/"
  policy = "{\"Statement\":[{\"Action\":[\"iam:CreateServiceLinkedRole\"],\"Condition\":{\"StringEquals\":{\"iam:AWSServiceName\":\"elasticloadbalancing.amazonaws.com\"}},\"Effect\":\"Allow\",\"Resource\":\"*\"},{\"Action\":[\"ec2:DescribeAccountAttributes\",\"ec2:DescribeAddresses\",\"ec2:DescribeAvailabilityZones\",\"ec2:DescribeInternetGateways\",\"ec2:DescribeVpcs\",\"ec2:DescribeVpcPeeringConnections\",\"ec2:DescribeSubnets\",\"ec2:DescribeSecurityGroups\",\"ec2:DescribeInstances\",\"ec2:DescribeNetworkInterfaces\",\"ec2:DescribeTags\",\"ec2:GetCoipPoolUsage\",\"ec2:DescribeCoipPools\",\"elasticloadbalancing:DescribeLoadBalancers\",\"elasticloadbalancing:DescribeLoadBalancerAttributes\",\"elasticloadbalancing:DescribeListeners\",\"elasticloadbalancing:DescribeListenerCertificates\",\"elasticloadbalancing:DescribeSSLPolicies\",\"elasticloadbalancing:DescribeRules\",\"elasticloadbalancing:DescribeTargetGroups\",\"elasticloadbalancing:DescribeTargetGroupAttributes\",\"elasticloadbalancing:DescribeTargetHealth\",\"elasticloadbalancing:DescribeTags\",\"elasticloadbalancing:DescribeTrustStores\"],\"Effect\":\"Allow\",\"Resource\":\"*\"},{\"Action\":[\"cognito-idp:DescribeUserPoolClient\",\"acm:ListCertificates\",\"acm:DescribeCertificate\",\"iam:ListServerCertificates\",\"iam:GetServerCertificate\",\"waf-regional:GetWebACL\",\"waf-regional:GetWebACLForResource\",\"waf-regional:AssociateWebACL\",\"waf-regional:DisassociateWebACL\",\"wafv2:GetWebACL\",\"wafv2:GetWebACLForResource\",\"wafv2:AssociateWebACL\",\"wafv2:DisassociateWebACL\",\"shield:GetSubscriptionState\",\"shield:DescribeProtection\",\"shield:CreateProtection\",\"shield:DeleteProtection\"],\"Effect\":\"Allow\",\"Resource\":\"*\"},{\"Action\":[\"ec2:AuthorizeSecurityGroupIngress\",\"ec2:RevokeSecurityGroupIngress\"],\"Effect\":\"Allow\",\"Resource\":\"*\"},{\"Action\":[\"ec2:CreateSecurityGroup\"],\"Effect\":\"Allow\",\"Resource\":\"*\"},{\"Action\":[\"ec2:CreateTags\"],\"Condition\":{\"Null\":{\"aws:RequestTag/elbv2.k8s.aws/cluster\":\"false\"},\"StringEquals\":{\"ec2:CreateAction\":\"CreateSecurityGroup\"}},\"Effect\":\"Allow\",\"Resource\":\"arn:aws:ec2:*:*:security-group/*\"},{\"Action\":[\"ec2:CreateTags\",\"ec2:DeleteTags\"],\"Condition\":{\"Null\":{\"aws:RequestTag/elbv2.k8s.aws/cluster\":\"true\",\"aws:ResourceTag/elbv2.k8s.aws/cluster\":\"false\"}},\"Effect\":\"Allow\",\"Resource\":\"arn:aws:ec2:*:*:security-group/*\"},{\"Action\":[\"ec2:AuthorizeSecurityGroupIngress\",\"ec2:RevokeSecurityGroupIngress\",\"ec2:DeleteSecurityGroup\"],\"Condition\":{\"Null\":{\"aws:ResourceTag/elbv2.k8s.aws/cluster\":\"false\"}},\"Effect\":\"Allow\",\"Resource\":\"*\"},{\"Action\":[\"elasticloadbalancing:CreateLoadBalancer\",\"elasticloadbalancing:CreateTargetGroup\"],\"Condition\":{\"Null\":{\"aws:RequestTag/elbv2.k8s.aws/cluster\":\"false\"}},\"Effect\":\"Allow\",\"Resource\":\"*\"},{\"Action\":[\"elasticloadbalancing:CreateListener\",\"elasticloadbalancing:DeleteListener\",\"elasticloadbalancing:CreateRule\",\"elasticloadbalancing:DeleteRule\"],\"Effect\":\"Allow\",\"Resource\":\"*\"},{\"Action\":[\"elasticloadbalancing:AddTags\",\"elasticloadbalancing:RemoveTags\"],\"Condition\":{\"Null\":{\"aws:RequestTag/elbv2.k8s.aws/cluster\":\"true\",\"aws:ResourceTag/elbv2.k8s.aws/cluster\":\"false\"}},\"Effect\":\"Allow\",\"Resource\":[\"arn:aws:elasticloadbalancing:*:*:targetgroup/*/*\",\"arn:aws:elasticloadbalancing:*:*:loadbalancer/net/*/*\",\"arn:aws:elasticloadbalancing:*:*:loadbalancer/app/*/*\"]},{\"Action\":[\"elasticloadbalancing:AddTags\",\"elasticloadbalancing:RemoveTags\"],\"Effect\":\"Allow\",\"Resource\":[\"arn:aws:elasticloadbalancing:*:*:listener/net/*/*/*\",\"arn:aws:elasticloadbalancing:*:*:listener/app/*/*/*\",\"arn:aws:elasticloadbalancing:*:*:listener-rule/net/*/*/*\",\"arn:aws:elasticloadbalancing:*:*:listener-rule/app/*/*/*\"]},{\"Action\":[\"elasticloadbalancing:ModifyLoadBalancerAttributes\",\"elasticloadbalancing:SetIpAddressType\",\"elasticloadbalancing:SetSecurityGroups\",\"elasticloadbalancing:SetSubnets\",\"elasticloadbalancing:DeleteLoadBalancer\",\"elasticloadbalancing:ModifyTargetGroup\",\"elasticloadbalancing:ModifyTargetGroupAttributes\",\"elasticloadbalancing:DeleteTargetGroup\"],\"Condition\":{\"Null\":{\"aws:ResourceTag/elbv2.k8s.aws/cluster\":\"false\"}},\"Effect\":\"Allow\",\"Resource\":\"*\"},{\"Action\":[\"elasticloadbalancing:AddTags\"],\"Condition\":{\"Null\":{\"aws:RequestTag/elbv2.k8s.aws/cluster\":\"false\"},\"StringEquals\":{\"elasticloadbalancing:CreateAction\":[\"CreateTargetGroup\",\"CreateLoadBalancer\"]}},\"Effect\":\"Allow\",\"Resource\":[\"arn:aws:elasticloadbalancing:*:*:targetgroup/*/*\",\"arn:aws:elasticloadbalancing:*:*:loadbalancer/net/*/*\",\"arn:aws:elasticloadbalancing:*:*:loadbalancer/app/*/*\"]},{\"Action\":[\"elasticloadbalancing:RegisterTargets\",\"elasticloadbalancing:DeregisterTargets\"],\"Effect\":\"Allow\",\"Resource\":\"arn:aws:elasticloadbalancing:*:*:targetgroup/*/*\"},{\"Action\":[\"elasticloadbalancing:SetWebAcl\",\"elasticloadbalancing:ModifyListener\",\"elasticloadbalancing:AddListenerCertificates\",\"elasticloadbalancing:RemoveListenerCertificates\",\"elasticloadbalancing:ModifyRule\"],\"Effect\":\"Allow\",\"Resource\":\"*\"},{\"Action\":[\"sts:*\"],\"Effect\":\"Allow\",\"Resource\":\"*\"}],\"Version\":\"2012-10-17\"}"
}

resource "aws_iam_policy" "arn_aws_iam__850995566165_policy_eficar_loki_s3_role" {
  description = "EFICAR-LOKI-S3-ROLE"
  name        = aws_iam_role.eficar_loki_s3_role.name
  path        = "/"
  policy      = "{\"Statement\":[{\"Action\":[\"s3:PutObject\",\"s3:GetObject\",\"s3:ListBucket\",\"s3:DeleteObject\"],\"Effect\":\"Allow\",\"Resource\":[\"arn:aws:s3:::eficar-grafana-bucket\",\"arn:aws:s3:::eficar-grafana-bucket/*\"],\"Sid\":\"VisualEditor0\"}],\"Version\":\"2012-10-17\"}"
}

resource "aws_iam_role" "amazoneksvpccnirole" {
  tags = {
    "alpha.eksctl.io/cluster-name"                = aws_db_instance.eficar_prod.username
    "alpha.eksctl.io/eksctl-version"              = "0.189.0"
    "alpha.eksctl.io/iamserviceaccount-name"      = "kube-system/aws-node"
    "eksctl.cluster.k8s.io/v1alpha1/cluster-name" = "eficar"
  }

  tags_all = {
    "alpha.eksctl.io/cluster-name"                = "eficar"
    "alpha.eksctl.io/eksctl-version"              = "0.189.0"
    "alpha.eksctl.io/iamserviceaccount-name"      = "kube-system/aws-node"
    "eksctl.cluster.k8s.io/v1alpha1/cluster-name" = "eficar"
  }

  assume_role_policy = "{\"Version\":\"2012-10-17\",\"Statement\":[{\"Effect\":\"Allow\",\"Principal\":{\"Federated\":\"arn:aws:iam::850995566165:oidc-provider/oidc.eks.ap-northeast-2.amazonaws.com/id/FF62B3CB50C5667F6B5C4ADF6187DB30\"},\"Action\":\"sts:AssumeRoleWithWebIdentity\",\"Condition\":{\"StringEquals\":{\"oidc.eks.ap-northeast-2.amazonaws.com/id/FF62B3CB50C5667F6B5C4ADF6187DB30:aud\":\"sts.amazonaws.com\",\"oidc.eks.ap-northeast-2.amazonaws.com/id/FF62B3CB50C5667F6B5C4ADF6187DB30:sub\":\"system:serviceaccount:kube-system:aws-node\"}}}]}"
  inline_policy {
  }

  managed_policy_arns  = ["arn:aws:iam::aws:policy/AmazonEKS_CNI_Policy"]
  max_session_duration = 3600
  name                 = "AmazonEKSVPCCNIRole"
  path                 = aws_iam_policy.arn_aws_iam__850995566165_policy_eficar_loki_s3_role.path
}

resource "aws_iam_role" "argocd" {
  assume_role_policy = "{\"Version\":\"2012-10-17\",\"Statement\":[{\"Effect\":\"Allow\",\"Principal\":{\"Service\":\"eks-fargate-pods.amazonaws.com\"},\"Action\":\"sts:AssumeRole\"}]}"
  description        = "Allows access to other AWS service resources that are required to run Amazon EKS pods on AWS Fargate."
  inline_policy {
  }

  managed_policy_arns  = ["arn:aws:iam::aws:policy/AmazonEKSFargatePodExecutionRolePolicy"]
  max_session_duration = 3600
  name                 = "argocd"
  path                 = aws_iam_policy.arn_aws_iam__850995566165_policy_eficar_loki_s3_role.path
}

resource "aws_iam_role" "awsserviceroleforamazoneks" {
  assume_role_policy = "{\"Version\":\"2012-10-17\",\"Statement\":[{\"Effect\":\"Allow\",\"Principal\":{\"Service\":\"eks.amazonaws.com\"},\"Action\":\"sts:AssumeRole\"}]}"
  description        = "Allows Amazon EKS to call AWS services on your behalf."
  inline_policy {
  }

  managed_policy_arns  = ["arn:aws:iam::aws:policy/aws-service-role/AmazonEKSServiceRolePolicy"]
  max_session_duration = 3600
  name                 = "AWSServiceRoleForAmazonEKS"
  path                 = "/aws-service-role/eks.amazonaws.com/"
}

resource "aws_iam_role" "awsserviceroleforamazoneksnodegroup" {
  assume_role_policy = "{\"Version\":\"2012-10-17\",\"Statement\":[{\"Effect\":\"Allow\",\"Principal\":{\"Service\":\"eks-nodegroup.amazonaws.com\"},\"Action\":\"sts:AssumeRole\"}]}"
  description        = "This policy allows Amazon EKS to create and manage Nodegroups"
  inline_policy {
  }

  managed_policy_arns  = ["arn:aws:iam::aws:policy/aws-service-role/AWSServiceRoleForAmazonEKSNodegroup"]
  max_session_duration = 3600
  name                 = "AWSServiceRoleForAmazonEKSNodegroup"
  path                 = "/aws-service-role/eks-nodegroup.amazonaws.com/"
}

resource "aws_iam_role" "awsserviceroleforamazonmq" {
  assume_role_policy = "{\"Version\":\"2012-10-17\",\"Statement\":[{\"Effect\":\"Allow\",\"Principal\":{\"Service\":\"mq.amazonaws.com\"},\"Action\":\"sts:AssumeRole\"}]}"
  description        = "Allows Amazon MQ to call AWS services on your behalf"
  inline_policy {
  }

  managed_policy_arns  = ["arn:aws:iam::aws:policy/aws-service-role/AmazonMQServiceRolePolicy"]
  max_session_duration = 3600
  name                 = "AWSServiceRoleForAmazonMQ"
  path                 = "/aws-service-role/mq.amazonaws.com/"
}

resource "aws_iam_role" "awsserviceroleforapplicationinsights" {
  assume_role_policy = "{\"Version\":\"2012-10-17\",\"Statement\":[{\"Effect\":\"Allow\",\"Principal\":{\"Service\":\"application-insights.amazonaws.com\"},\"Action\":\"sts:AssumeRole\"}]}"
  description        = "Allows Cloudwatch Application Insights to call AWS services on customer's behalf"
  inline_policy {
  }

  managed_policy_arns  = ["arn:aws:iam::aws:policy/aws-service-role/CloudwatchApplicationInsightsServiceLinkedRolePolicy"]
  max_session_duration = 3600
  name                 = "AWSServiceRoleForApplicationInsights"
  path                 = "/aws-service-role/application-insights.amazonaws.com/"
}

resource "aws_iam_role" "awsserviceroleforautoscaling" {
  assume_role_policy = "{\"Version\":\"2012-10-17\",\"Statement\":[{\"Effect\":\"Allow\",\"Principal\":{\"Service\":\"autoscaling.amazonaws.com\"},\"Action\":\"sts:AssumeRole\"}]}"
  description        = "Default Service-Linked Role enables access to AWS Services and Resources used or managed by Auto Scaling"
  inline_policy {
  }

  managed_policy_arns  = ["arn:aws:iam::aws:policy/aws-service-role/AutoScalingServiceRolePolicy"]
  max_session_duration = 3600
  name                 = "AWSServiceRoleForAutoScaling"
  path                 = "/aws-service-role/autoscaling.amazonaws.com/"
}

resource "aws_iam_role" "awsserviceroleforcloudwatchapplicationsignals" {
  assume_role_policy = "{\"Version\":\"2012-10-17\",\"Statement\":[{\"Effect\":\"Allow\",\"Principal\":{\"Service\":\"application-signals.cloudwatch.amazonaws.com\"},\"Action\":\"sts:AssumeRole\"}]}"
  description        = "CloudWatch ApplicationSignals creates Service Linked Role to collect signals from other relevant AWS services."
  inline_policy {
  }

  managed_policy_arns  = ["arn:aws:iam::aws:policy/aws-service-role/CloudWatchApplicationSignalsServiceRolePolicy"]
  max_session_duration = 3600
  name                 = "AWSServiceRoleForCloudWatchApplicationSignals"
  path                 = "/aws-service-role/application-signals.cloudwatch.amazonaws.com/"
}

resource "aws_iam_role" "awsservicerolefordocdb_elastic" {
  assume_role_policy = "{\"Version\":\"2012-10-17\",\"Statement\":[{\"Effect\":\"Allow\",\"Principal\":{\"Service\":\"docdb-elastic.amazonaws.com\"},\"Action\":\"sts:AssumeRole\"}]}"
  inline_policy {
  }

  managed_policy_arns  = ["arn:aws:iam::aws:policy/aws-service-role/AmazonDocDB-ElasticServiceRolePolicy"]
  max_session_duration = 3600
  name                 = "AWSServiceRoleForDocDB-Elastic"
  path                 = "/aws-service-role/docdb-elastic.amazonaws.com/"
}

resource "aws_iam_role" "awsserviceroleforelasticloadbalancing" {
  assume_role_policy = "{\"Version\":\"2012-10-17\",\"Statement\":[{\"Effect\":\"Allow\",\"Principal\":{\"Service\":\"elasticloadbalancing.amazonaws.com\"},\"Action\":\"sts:AssumeRole\"}]}"
  description        = "Allows ELB to call AWS services on your behalf."
  inline_policy {
  }

  managed_policy_arns  = ["arn:aws:iam::aws:policy/aws-service-role/AWSElasticLoadBalancingServiceRolePolicy"]
  max_session_duration = 3600
  name                 = "AWSServiceRoleForElasticLoadBalancing"
  path                 = "/aws-service-role/elasticloadbalancing.amazonaws.com/"
}

resource "aws_iam_role" "awsserviceroleforglobalaccelerator" {
  assume_role_policy = "{\"Version\":\"2012-10-17\",\"Statement\":[{\"Effect\":\"Allow\",\"Principal\":{\"Service\":\"globalaccelerator.amazonaws.com\"},\"Action\":\"sts:AssumeRole\"}]}"
  description        = "Allows Global Accelerator to call AWS services on customer's behalf"
  inline_policy {
  }

  managed_policy_arns  = ["arn:aws:iam::aws:policy/aws-service-role/AWSGlobalAcceleratorSLRPolicy"]
  max_session_duration = 3600
  name                 = "AWSServiceRoleForGlobalAccelerator"
  path                 = "/aws-service-role/globalaccelerator.amazonaws.com/"
}

resource "aws_iam_role" "awsserviceroleforrds" {
  assume_role_policy = "{\"Version\":\"2012-10-17\",\"Statement\":[{\"Effect\":\"Allow\",\"Principal\":{\"Service\":\"rds.amazonaws.com\"},\"Action\":\"sts:AssumeRole\"}]}"
  description        = "Allows Amazon RDS to manage AWS resources on your behalf"
  inline_policy {
  }

  managed_policy_arns  = ["arn:aws:iam::aws:policy/aws-service-role/AmazonRDSServiceRolePolicy"]
  max_session_duration = 3600
  name                 = "AWSServiceRoleForRDS"
  path                 = "/aws-service-role/rds.amazonaws.com/"
}

resource "aws_iam_role" "awsserviceroleforresourceexplorer" {
  assume_role_policy = "{\"Version\":\"2012-10-17\",\"Statement\":[{\"Effect\":\"Allow\",\"Principal\":{\"Service\":\"resource-explorer-2.amazonaws.com\"},\"Action\":\"sts:AssumeRole\"}]}"
  inline_policy {
  }

  managed_policy_arns  = ["arn:aws:iam::aws:policy/aws-service-role/AWSResourceExplorerServiceRolePolicy"]
  max_session_duration = 3600
  name                 = "AWSServiceRoleForResourceExplorer"
  path                 = "/aws-service-role/resource-explorer-2.amazonaws.com/"
}

resource "aws_iam_role" "awsserviceroleforsupport" {
  assume_role_policy = "{\"Version\":\"2012-10-17\",\"Statement\":[{\"Effect\":\"Allow\",\"Principal\":{\"Service\":\"support.amazonaws.com\"},\"Action\":\"sts:AssumeRole\"}]}"
  description        = "Enables resource access for AWS to provide billing, administrative and support services"
  inline_policy {
  }

  managed_policy_arns  = ["arn:aws:iam::aws:policy/aws-service-role/AWSSupportServiceRolePolicy"]
  max_session_duration = 3600
  name                 = "AWSServiceRoleForSupport"
  path                 = "/aws-service-role/support.amazonaws.com/"
}

resource "aws_iam_role" "awsservicerolefortrustedadvisor" {
  assume_role_policy = "{\"Version\":\"2012-10-17\",\"Statement\":[{\"Effect\":\"Allow\",\"Principal\":{\"Service\":\"trustedadvisor.amazonaws.com\"},\"Action\":\"sts:AssumeRole\"}]}"
  description        = "Access for the AWS Trusted Advisor Service to help reduce cost, increase performance, and improve security of your AWS environment."
  inline_policy {
  }

  managed_policy_arns  = ["arn:aws:iam::aws:policy/aws-service-role/AWSTrustedAdvisorServiceRolePolicy"]
  max_session_duration = 3600
  name                 = "AWSServiceRoleForTrustedAdvisor"
  path                 = "/aws-service-role/trustedadvisor.amazonaws.com/"
}

resource "aws_iam_role" "ec2_ssm_role" {
  assume_role_policy = "{\"Version\":\"2012-10-17\",\"Statement\":[{\"Effect\":\"Allow\",\"Principal\":{\"Service\":\"ec2.amazonaws.com\"},\"Action\":\"sts:AssumeRole\"}]}"
  description        = "Allows EC2 instances to call AWS services on your behalf."
  inline_policy {
  }

  managed_policy_arns  = ["arn:aws:iam::aws:policy/AmazonSSMManagedInstanceCore"]
  max_session_duration = 3600
  name                 = "EC2-SSM-Role"
  path                 = aws_iam_policy.arn_aws_iam__850995566165_policy_eficar_loki_s3_role.path
}

resource "aws_iam_role" "eficar_ebs_csi_role" {
  assume_role_policy = "{\"Version\":\"2012-10-17\",\"Statement\":[{\"Effect\":\"Allow\",\"Principal\":{\"Federated\":\"arn:aws:iam::850995566165:oidc-provider/oidc.eks.ap-northeast-2.amazonaws.com/id/F21FB460853F6218C7F83797A4FB7ABD\"},\"Action\":\"sts:AssumeRoleWithWebIdentity\",\"Condition\":{\"StringEquals\":{\"oidc.eks.ap-northeast-2.amazonaws.com/id/F21FB460853F6218C7F83797A4FB7ABD:sub\":\"system:serviceaccount:kube-system:ebs-csi-controller-sa\",\"oidc.eks.ap-northeast-2.amazonaws.com/id/F21FB460853F6218C7F83797A4FB7ABD:aud\":\"sts.amazonaws.com\"}}}]}"
  description        = "EFICAR-EBS-CSI-ROLE"
  inline_policy {
  }

  managed_policy_arns  = ["arn:aws:iam::aws:policy/service-role/AmazonEBSCSIDriverPolicy"]
  max_session_duration = 3600
  name                 = "EFICAR-EBS-CSI-ROLE"
  path                 = aws_iam_policy.arn_aws_iam__850995566165_policy_eficar_loki_s3_role.path
}

resource "aws_iam_role" "eficar_eks_cluster_role" {
  assume_role_policy = "{\"Version\":\"2012-10-17\",\"Statement\":[{\"Effect\":\"Allow\",\"Principal\":{\"Service\":\"eks.amazonaws.com\"},\"Action\":\"sts:AssumeRole\"}]}"
  description        = "Allows access to other AWS service resources that are required to operate clusters managed by EKS."
  inline_policy {
  }

  managed_policy_arns  = ["arn:aws:iam::aws:policy/AmazonEKSClusterPolicy"]
  max_session_duration = 3600
  name                 = "EFICAR-EKS-CLUSTER-ROLE"
  path                 = aws_iam_policy.arn_aws_iam__850995566165_policy_eficar_loki_s3_role.path
}

resource "aws_iam_role" "eficar_loadb_balancer_ctrl_role" {
  tags = {
    "alpha.eksctl.io/cluster-name"                = "EFICAR-CLUSTER"
    "alpha.eksctl.io/eksctl-version"              = "0.189.0"
    "alpha.eksctl.io/iamserviceaccount-name"      = "kube-system/aws-load-balancer-controller"
    "eksctl.cluster.k8s.io/v1alpha1/cluster-name" = aws_eks_cluster.eficar_cluster.id
  }

  tags_all = {
    "alpha.eksctl.io/cluster-name"                = "EFICAR-CLUSTER"
    "alpha.eksctl.io/eksctl-version"              = "0.189.0"
    "alpha.eksctl.io/iamserviceaccount-name"      = "kube-system/aws-load-balancer-controller"
    "eksctl.cluster.k8s.io/v1alpha1/cluster-name" = "EFICAR-CLUSTER"
  }

  assume_role_policy = "{\"Version\":\"2012-10-17\",\"Statement\":[{\"Effect\":\"Allow\",\"Principal\":{\"Federated\":\"arn:aws:iam::850995566165:oidc-provider/oidc.eks.ap-northeast-2.amazonaws.com/id/F21FB460853F6218C7F83797A4FB7ABD\"},\"Action\":\"sts:AssumeRoleWithWebIdentity\",\"Condition\":{\"StringEquals\":{\"oidc.eks.ap-northeast-2.amazonaws.com/id/F21FB460853F6218C7F83797A4FB7ABD:sub\":\"system:serviceaccount:kube-system:aws-load-balancer-controller\",\"oidc.eks.ap-northeast-2.amazonaws.com/id/F21FB460853F6218C7F83797A4FB7ABD:aud\":\"sts.amazonaws.com\"}}}]}"
  inline_policy {
  }

  managed_policy_arns  = ["arn:aws:iam::850995566165:policy/EFICAR-LOADB-BALANCER-CTRL-ROLE"]
  max_session_duration = 3600
  name                 = "EFICAR-LOADB-BALANCER-CTRL-ROLE"
  path                 = aws_iam_policy.arn_aws_iam__850995566165_policy_eficar_loki_s3_role.path
}

resource "aws_iam_role" "eficar_loki_s3_role" {
  assume_role_policy = "{\"Version\":\"2012-10-17\",\"Statement\":[{\"Effect\":\"Allow\",\"Principal\":{\"Federated\":\"arn:aws:iam::850995566165:oidc-provider/oidc.eks.ap-northeast-2.amazonaws.com/id/F21FB460853F6218C7F83797A4FB7ABD\"},\"Action\":\"sts:AssumeRoleWithWebIdentity\",\"Condition\":{\"StringEquals\":{\"oidc.eks.ap-northeast-2.amazonaws.com/id/F21FB460853F6218C7F83797A4FB7ABD:sub\":\"system:serviceaccount:grafana:eficar-loki\",\"oidc.eks.ap-northeast-2.amazonaws.com/id/F21FB460853F6218C7F83797A4FB7ABD:aud\":\"sts.amazonaws.com\"}}}]}"
  description        = "EFICAR-LOKI-S3-ROLE"
  inline_policy {
  }

  managed_policy_arns  = ["arn:aws:iam::850995566165:policy/EFICAR-LOKI-S3-ROLE"]
  max_session_duration = 3600
  name                 = "EFICAR-LOKI-S3-ROLE"
  path                 = "/"
}

resource "aws_iam_role" "eficar_node_group" {
  assume_role_policy = "{\"Version\":\"2012-10-17\",\"Statement\":[{\"Effect\":\"Allow\",\"Principal\":{\"Service\":\"ec2.amazonaws.com\"},\"Action\":\"sts:AssumeRole\"}]}"
  description        = "Allows EC2 instances to call AWS services on your behalf."
  inline_policy {
  }

  managed_policy_arns  = ["arn:aws:iam::aws:policy/CloudWatchAgentServerPolicy", "arn:aws:iam::aws:policy/AmazonEC2ContainerRegistryReadOnly", "arn:aws:iam::aws:policy/AmazonEKSWorkerNodePolicy"]
  max_session_duration = 3600
  name                 = "EFICAR-NODE-GROUP"
  path                 = aws_iam_policy.arn_aws_iam__850995566165_policy_eficar_loki_s3_role.path
}

resource "aws_iam_role" "eks_cni_role" {
  assume_role_policy = "{\"Version\":\"2012-10-17\",\"Statement\":[{\"Effect\":\"Allow\",\"Principal\":{\"Federated\":\"arn:aws:iam::850995566165:oidc-provider/oidc.eks.ap-northeast-2.amazonaws.com/id/F21FB460853F6218C7F83797A4FB7ABD\"},\"Action\":\"sts:AssumeRoleWithWebIdentity\",\"Condition\":{\"StringEquals\":{\"oidc.eks.ap-northeast-2.amazonaws.com/id/F21FB460853F6218C7F83797A4FB7ABD:aud\":\"sts.amazonaws.com\",\"oidc.eks.ap-northeast-2.amazonaws.com/id/F21FB460853F6218C7F83797A4FB7ABD:sub\":\"system:serviceaccount:kube-system:aws-node\"}}}]}"
  description        = "EKS-CNI-ROLE"
  inline_policy {
  }

  managed_policy_arns  = ["arn:aws:iam::aws:policy/AmazonEKS_CNI_Policy"]
  max_session_duration = 3600
  name                 = "EKS-CNI-ROLE"
  path                 = aws_iam_policy.arn_aws_iam__850995566165_policy_eficar_loki_s3_role.path
}

resource "aws_iam_role" "msa_eficar" {
  assume_role_policy = "{\"Version\":\"2012-10-17\",\"Statement\":[{\"Effect\":\"Allow\",\"Principal\":{\"Service\":\"ec2.amazonaws.com\"},\"Action\":\"sts:AssumeRole\"}]}"
  description        = "Allows EC2 instances to call AWS services on your behalf."
  inline_policy {
  }

  managed_policy_arns  = ["arn:aws:iam::aws:policy/AmazonEKS_CNI_Policy", "arn:aws:iam::aws:policy/AmazonEC2ContainerRegistryReadOnly", "arn:aws:iam::aws:policy/AmazonEKSWorkerNodePolicy"]
  max_session_duration = 3600
  name                 = "msa-eficar"
  path                 = aws_iam_policy.arn_aws_iam__850995566165_policy_eficar_loki_s3_role.path
}

resource "aws_iam_role" "msa_eficar_eks_role" {
  assume_role_policy = "{\"Version\":\"2012-10-17\",\"Statement\":[{\"Effect\":\"Allow\",\"Principal\":{\"Service\":\"eks.amazonaws.com\"},\"Action\":\"sts:AssumeRole\"}]}"
  description        = "Allows access to other AWS service resources that are required to operate clusters managed by EKS."
  inline_policy {
  }

  managed_policy_arns  = ["arn:aws:iam::aws:policy/AmazonEKSClusterPolicy"]
  max_session_duration = 3600
  name                 = "msa-eficar-eks-role"
  path                 = aws_iam_policy.arn_aws_iam__850995566165_policy_eficar_loki_s3_role.path
}

resource "aws_iam_role" "rds_monitoring_role" {
  assume_role_policy = "{\"Version\":\"2012-10-17\",\"Statement\":[{\"Sid\":\"\",\"Effect\":\"Allow\",\"Principal\":{\"Service\":\"monitoring.rds.amazonaws.com\"},\"Action\":\"sts:AssumeRole\"}]}"
  inline_policy {
  }

  managed_policy_arns  = ["arn:aws:iam::aws:policy/service-role/AmazonRDSEnhancedMonitoringRole"]
  max_session_duration = 3600
  name                 = "rds-monitoring-role"
  path                 = aws_iam_policy.arn_aws_iam__850995566165_policy_eficar_loki_s3_role.path
}

resource "aws_iam_role_policy_attachment" "amazoneksvpccnirole_arn_aws_iam__aws_policy_amazoneks_cni_policy" {
  policy_arn = "arn:aws:iam::aws:policy/AmazonEKS_CNI_Policy"
  role       = aws_iam_role.amazoneksvpccnirole.id
}

resource "aws_iam_role_policy_attachment" "argocd_arn_aws_iam__aws_policy_amazoneksfargatepodexecutionrolepolicy" {
  policy_arn = "arn:aws:iam::aws:policy/AmazonEKSFargatePodExecutionRolePolicy"
  role       = aws_iam_role.argocd.id
}

resource "aws_iam_role_policy_attachment" "awsserviceroleforamazoneks_arn_aws_iam__aws_policy_aws_service_role_amazoneksservicerolepolicy" {
  policy_arn = "arn:aws:iam::aws:policy/aws-service-role/AmazonEKSServiceRolePolicy"
  role       = aws_iam_role.awsserviceroleforamazoneks.id
}

resource "aws_iam_role_policy_attachment" "awsserviceroleforamazoneksnodegroup_arn_aws_iam__aws_policy_aws_service_role_awsserviceroleforamazoneksnodegroup" {
  policy_arn = "arn:aws:iam::aws:policy/aws-service-role/AWSServiceRoleForAmazonEKSNodegroup"
  role       = aws_iam_role.awsserviceroleforamazoneksnodegroup.id
}

resource "aws_iam_role_policy_attachment" "awsserviceroleforamazonmq_arn_aws_iam__aws_policy_aws_service_role_amazonmqservicerolepolicy" {
  policy_arn = "arn:aws:iam::aws:policy/aws-service-role/AmazonMQServiceRolePolicy"
  role       = aws_iam_role.awsserviceroleforamazonmq.id
}

resource "aws_iam_role_policy_attachment" "awsserviceroleforapplicationinsights_arn_aws_iam__aws_policy_aws_service_role_cloudwatchapplicationinsightsservicelinkedrolepolicy" {
  policy_arn = "arn:aws:iam::aws:policy/aws-service-role/CloudwatchApplicationInsightsServiceLinkedRolePolicy"
  role       = aws_iam_role.awsserviceroleforapplicationinsights.id
}

resource "aws_iam_role_policy_attachment" "awsserviceroleforautoscaling_arn_aws_iam__aws_policy_aws_service_role_autoscalingservicerolepolicy" {
  policy_arn = "arn:aws:iam::aws:policy/aws-service-role/AutoScalingServiceRolePolicy"
  role       = aws_iam_role.awsserviceroleforautoscaling.id
}

resource "aws_iam_role_policy_attachment" "awsserviceroleforcloudwatchapplicationsignals_arn_aws_iam__aws_policy_aws_service_role_cloudwatchapplicationsignalsservicerolepolicy" {
  policy_arn = "arn:aws:iam::aws:policy/aws-service-role/CloudWatchApplicationSignalsServiceRolePolicy"
  role       = aws_iam_role.awsserviceroleforcloudwatchapplicationsignals.name
}

resource "aws_iam_role_policy_attachment" "awsservicerolefordocdb_elastic_arn_aws_iam__aws_policy_aws_service_role_amazondocdb_elasticservicerolepolicy" {
  policy_arn = "arn:aws:iam::aws:policy/aws-service-role/AmazonDocDB-ElasticServiceRolePolicy"
  role       = aws_iam_role.awsservicerolefordocdb_elastic.id
}

resource "aws_iam_role_policy_attachment" "awsserviceroleforelasticloadbalancing_arn_aws_iam__aws_policy_aws_service_role_awselasticloadbalancingservicerolepolicy" {
  policy_arn = "arn:aws:iam::aws:policy/aws-service-role/AWSElasticLoadBalancingServiceRolePolicy"
  role       = aws_iam_role.awsserviceroleforelasticloadbalancing.id
}

resource "aws_iam_role_policy_attachment" "awsserviceroleforglobalaccelerator_arn_aws_iam__aws_policy_aws_service_role_awsglobalacceleratorslrpolicy" {
  policy_arn = "arn:aws:iam::aws:policy/aws-service-role/AWSGlobalAcceleratorSLRPolicy"
  role       = aws_iam_role.awsserviceroleforglobalaccelerator.id
}

resource "aws_iam_role_policy_attachment" "awsserviceroleforrds_arn_aws_iam__aws_policy_aws_service_role_amazonrdsservicerolepolicy" {
  policy_arn = "arn:aws:iam::aws:policy/aws-service-role/AmazonRDSServiceRolePolicy"
  role       = aws_iam_role.awsserviceroleforrds.id
}

resource "aws_iam_role_policy_attachment" "awsserviceroleforresourceexplorer_arn_aws_iam__aws_policy_aws_service_role_awsresourceexplorerservicerolepolicy" {
  policy_arn = "arn:aws:iam::aws:policy/aws-service-role/AWSResourceExplorerServiceRolePolicy"
  role       = aws_iam_role.awsserviceroleforresourceexplorer.id
}

resource "aws_iam_role_policy_attachment" "awsserviceroleforsupport_arn_aws_iam__aws_policy_aws_service_role_awssupportservicerolepolicy" {
  policy_arn = "arn:aws:iam::aws:policy/aws-service-role/AWSSupportServiceRolePolicy"
  role       = aws_iam_role.awsserviceroleforsupport.id
}

resource "aws_iam_role_policy_attachment" "awsservicerolefortrustedadvisor_arn_aws_iam__aws_policy_aws_service_role_awstrustedadvisorservicerolepolicy" {
  policy_arn = "arn:aws:iam::aws:policy/aws-service-role/AWSTrustedAdvisorServiceRolePolicy"
  role       = aws_iam_role.awsservicerolefortrustedadvisor.id
}

resource "aws_iam_role_policy_attachment" "ec2_ssm_role_arn_aws_iam__aws_policy_amazonssmmanagedinstancecore" {
  policy_arn = "arn:aws:iam::aws:policy/AmazonSSMManagedInstanceCore"
  role       = aws_iam_role.ec2_ssm_role.id
}

resource "aws_iam_role_policy_attachment" "eficar_ebs_csi_role_arn_aws_iam__aws_policy_service_role_amazonebscsidriverpolicy" {
  policy_arn = "arn:aws:iam::aws:policy/service-role/AmazonEBSCSIDriverPolicy"
  role       = aws_iam_role.eficar_ebs_csi_role.id
}

resource "aws_iam_role_policy_attachment" "eficar_eks_cluster_role_arn_aws_iam__aws_policy_amazoneksclusterpolicy" {
  policy_arn = "arn:aws:iam::aws:policy/AmazonEKSClusterPolicy"
  role       = aws_iam_role.eficar_eks_cluster_role.id
}

resource "aws_iam_role_policy_attachment" "eficar_loadb_balancer_ctrl_role_arn_aws_iam__850995566165_policy_eficar_loadb_balancer_ctrl_role" {
  policy_arn = aws_iam_policy.arn_aws_iam__850995566165_policy_eficar_loadb_balancer_ctrl_role.arn
  role       = aws_iam_role.eficar_loadb_balancer_ctrl_role.id
}

resource "aws_iam_role_policy_attachment" "eficar_loki_s3_role_arn_aws_iam__850995566165_policy_eficar_loki_s3_role" {
  policy_arn = aws_iam_policy.arn_aws_iam__850995566165_policy_eficar_loki_s3_role.arn
  role       = aws_iam_role.eficar_loki_s3_role.name
}

resource "aws_iam_role_policy_attachment" "eficar_node_group_arn_aws_iam__aws_policy_amazonec2containerregistryreadonly" {
  policy_arn = "arn:aws:iam::aws:policy/AmazonEC2ContainerRegistryReadOnly"
  role       = aws_iam_role.eficar_node_group.id
}

resource "aws_iam_role_policy_attachment" "eficar_node_group_arn_aws_iam__aws_policy_amazoneksworkernodepolicy" {
  policy_arn = "arn:aws:iam::aws:policy/AmazonEKSWorkerNodePolicy"
  role       = aws_iam_role.eficar_node_group.id
}

resource "aws_iam_role_policy_attachment" "eficar_node_group_arn_aws_iam__aws_policy_cloudwatchagentserverpolicy" {
  policy_arn = "arn:aws:iam::aws:policy/CloudWatchAgentServerPolicy"
  role       = aws_iam_role.eficar_node_group.name
}

resource "aws_iam_role_policy_attachment" "eks_cni_role_arn_aws_iam__aws_policy_amazoneks_cni_policy" {
  policy_arn = "arn:aws:iam::aws:policy/AmazonEKS_CNI_Policy"
  role       = aws_iam_role.eks_cni_role.id
}

resource "aws_iam_role_policy_attachment" "msa_eficar_arn_aws_iam__aws_policy_amazonec2containerregistryreadonly" {
  policy_arn = "arn:aws:iam::aws:policy/AmazonEC2ContainerRegistryReadOnly"
  role       = aws_iam_role.msa_eficar.id
}

resource "aws_iam_role_policy_attachment" "msa_eficar_arn_aws_iam__aws_policy_amazoneks_cni_policy" {
  policy_arn = "arn:aws:iam::aws:policy/AmazonEKS_CNI_Policy"
  role       = aws_iam_role.msa_eficar.id
}

resource "aws_iam_role_policy_attachment" "msa_eficar_arn_aws_iam__aws_policy_amazoneksworkernodepolicy" {
  policy_arn = "arn:aws:iam::aws:policy/AmazonEKSWorkerNodePolicy"
  role       = aws_iam_role.msa_eficar.id
}

resource "aws_iam_role_policy_attachment" "msa_eficar_eks_role_arn_aws_iam__aws_policy_amazoneksclusterpolicy" {
  policy_arn = "arn:aws:iam::aws:policy/AmazonEKSClusterPolicy"
  role       = aws_iam_role.msa_eficar_eks_role.id
}

resource "aws_iam_role_policy_attachment" "rds_monitoring_role_arn_aws_iam__aws_policy_service_role_amazonrdsenhancedmonitoringrole" {
  policy_arn = "arn:aws:iam::aws:policy/service-role/AmazonRDSEnhancedMonitoringRole"
  role       = aws_iam_role.rds_monitoring_role.id
}

resource "aws_iam_user" "choijh" {
  name = "choijh"
  path = aws_iam_policy.arn_aws_iam__850995566165_policy_eficar_loki_s3_role.path
}

resource "aws_iam_user" "dowork0711" {
  name = "dowork0711"
  path = aws_iam_policy.arn_aws_iam__850995566165_policy_eficar_loki_s3_role.path
}

resource "aws_iam_user" "eficar_estimate_file_tmp_bucket_user" {
  tags = {
    AKIA4MI2J2ZKYDX6WWF3 = "eficar-estimate-file-tmp-bucket-key"
  }

  tags_all = {
    AKIA4MI2J2ZKYDX6WWF3 = "eficar-estimate-file-tmp-bucket-key"
  }

  name = "eficar-estimate-file-tmp-bucket-user"
  path = aws_iam_policy.arn_aws_iam__850995566165_policy_eficar_loki_s3_role.path
}

resource "aws_iam_user" "eficar_estimate_image_tmp_bucket_user" {
  tags = {
    AKIA4MI2J2ZK3637MKNA = "eficar-estimate-image-tmp-bucket-user-key"
  }

  tags_all = {
    AKIA4MI2J2ZK3637MKNA = "eficar-estimate-image-tmp-bucket-user-key"
  }

  name = "eficar-estimate-image-tmp-bucket-user"
  path = aws_iam_policy.arn_aws_iam__850995566165_policy_eficar_loki_s3_role.path
}

resource "aws_iam_user" "fe_git_action" {
  name = "FE-git-action"
  path = aws_iam_policy.arn_aws_iam__850995566165_policy_eficar_loki_s3_role.path
}

resource "aws_iam_user" "gilhwoan" {
  tags = {
    AKIA4MI2J2ZKXO5OKSI4 = "eficar-work"
  }

  tags_all = {
    AKIA4MI2J2ZKXO5OKSI4 = "eficar-work"
  }

  name = "GILHWOAN"
  path = aws_iam_policy.arn_aws_iam__850995566165_policy_eficar_loki_s3_role.path
}

resource "aws_iam_user" "gmlim7794" {
  tags = {
    AKIA4MI2J2ZKR6YASMFX = "lim_eficar_aws"
    AKIA4MI2J2ZKWS6WOTWD = "gmlim-notebook"
  }

  tags_all = {
    AKIA4MI2J2ZKR6YASMFX = "lim_eficar_aws"
    AKIA4MI2J2ZKWS6WOTWD = "gmlim-notebook"
  }

  name = "gmlim7794"
  path = aws_iam_policy.arn_aws_iam__850995566165_policy_eficar_loki_s3_role.path
}

resource "aws_iam_user" "harryhyunbin" {
  name = "harryhyunbin"
  path = aws_iam_policy.arn_aws_iam__850995566165_policy_eficar_loki_s3_role.path
}

resource "aws_iam_user" "ihcheong" {
  name = "ihcheong"
  path = aws_iam_policy.arn_aws_iam__850995566165_policy_eficar_loki_s3_role.path
}

resource "aws_iam_user" "jslee8148" {
  tags = {
    AKIA4MI2J2ZKS2OC2LZE = "eficar_kubectl_login"
  }

  tags_all = {
    AKIA4MI2J2ZKS2OC2LZE = "eficar_kubectl_login"
  }

  name = "jslee8148"
  path = aws_iam_policy.arn_aws_iam__850995566165_policy_eficar_loki_s3_role.path
}

resource "aws_iam_user" "reverse_terraforming" {
  tags = {
    AKIA4MI2J2ZK4MGGKNSA = "0109"
  }

  tags_all = {
    AKIA4MI2J2ZK4MGGKNSA = "0109"
  }

  name = "reverse_terraforming"
  path = aws_iam_policy.arn_aws_iam__850995566165_policy_eficar_loki_s3_role.path
}

resource "aws_iam_user_policy_attachment" "choijh_arn_aws_iam__aws_policy_iamuserchangepassword" {
  policy_arn = "arn:aws:iam::aws:policy/IAMUserChangePassword"
  user       = aws_iam_user.choijh.id
}

resource "aws_iam_user_policy_attachment" "dowork0711_arn_aws_iam__aws_policy_iamuserchangepassword" {
  policy_arn = "arn:aws:iam::aws:policy/IAMUserChangePassword"
  user       = aws_iam_user.dowork0711.name
}

resource "aws_iam_user_policy_attachment" "eficar_estimate_file_tmp_bucket_user_arn_aws_iam__aws_policy_amazons3fullaccess" {
  policy_arn = "arn:aws:iam::aws:policy/AmazonS3FullAccess"
  user       = aws_iam_user.eficar_estimate_file_tmp_bucket_user.name
}

resource "aws_iam_user_policy_attachment" "eficar_estimate_image_tmp_bucket_user_arn_aws_iam__aws_policy_amazons3fullaccess" {
  policy_arn = "arn:aws:iam::aws:policy/AmazonS3FullAccess"
  user       = aws_iam_user.eficar_estimate_image_tmp_bucket_user.name
}

resource "aws_iam_user_policy_attachment" "gmlim7794_arn_aws_iam__aws_policy_iamuserchangepassword" {
  policy_arn = "arn:aws:iam::aws:policy/IAMUserChangePassword"
  user       = aws_iam_user.gmlim7794.id
}

resource "aws_iam_user_policy_attachment" "harryhyunbin_arn_aws_iam__aws_policy_iamuserchangepassword" {
  policy_arn = "arn:aws:iam::aws:policy/IAMUserChangePassword"
  user       = aws_iam_user.harryhyunbin.name
}

resource "aws_iam_user_policy_attachment" "ihcheong_arn_aws_iam__aws_policy_iamuserchangepassword" {
  policy_arn = "arn:aws:iam::aws:policy/IAMUserChangePassword"
  user       = aws_iam_user.ihcheong.id
}

resource "aws_iam_user_policy_attachment" "reverse_terraforming_arn_aws_iam__aws_policy_readonlyaccess" {
  policy_arn = "arn:aws:iam::aws:policy/ReadOnlyAccess"
  user       = aws_iam_user.reverse_terraforming.name
}
