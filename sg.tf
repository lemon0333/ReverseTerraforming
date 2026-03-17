
resource "aws_security_group" "eficar_admin_sg" {
  tags = {
    Name = "eficar-admin-sg"
  }

  tags_all = {
    Name = "eficar-admin-sg"
  }

  description = "launch-wizard-1 created 2024-11-21T01:38:53.650Z"
  egress {
    cidr_blocks = ["0.0.0.0/0"]
    from_port   = 0
    protocol    = "-1"
    to_port     = 0
  }

  ingress {
    cidr_blocks      = ["0.0.0.0/0"]
    from_port        = 80
    ipv6_cidr_blocks = ["::/0"]
    protocol         = "tcp"
    to_port          = 80
  }

  ingress {
    cidr_blocks = ["121.157.229.26/32"]
    from_port   = 22
    protocol    = "tcp"
    to_port     = 22
  }

  ingress {
    cidr_blocks      = ["0.0.0.0/0"]
    from_port        = 443
    ipv6_cidr_blocks = ["::/0"]
    protocol         = "tcp"
    to_port          = 443
  }

  name   = "launch-wizard-1"
  vpc_id = aws_vpc.next_app_vpc.id
}

resource "aws_security_group" "eks_cluster_sg_eficar_cluster_1745541113" {
  tags = {
    Name                                   = "eks-cluster-sg-EFICAR-CLUSTER-1745541113"
    "kubernetes.io/cluster/EFICAR-CLUSTER" = "owned"
  }

  tags_all = {
    Name                                   = "eks-cluster-sg-EFICAR-CLUSTER-1745541113"
    "kubernetes.io/cluster/EFICAR-CLUSTER" = "owned"
  }

  description = "EKS created security group applied to ENI that is attached to EKS Control Plane master nodes, as well as any managed workloads."
  egress {
    cidr_blocks = ["0.0.0.0/0"]
    from_port   = 0
    protocol    = "-1"
    to_port     = 0
  }

  ingress {
    description     = "elbv2.k8s.aws/targetGroupBinding=shared"
    from_port       = 3000
    protocol        = "tcp"
    security_groups = ["sg-055be7369c9d3bd1e"]
    to_port         = 3000
  }

  ingress {
    from_port = 0
    protocol  = "-1"
    self      = true
    to_port   = 0
  }

  name   = "eks-cluster-sg-EFICAR-CLUSTER-1745541113"
  vpc_id = aws_vpc.eficar_eks_vpc.id
}

resource "aws_security_group" "sg_000b20e268b49bed7" {
  description = "default VPC security group"
  egress {
    cidr_blocks = ["0.0.0.0/0"]
    from_port   = 0
    protocol    = "-1"
    to_port     = 0
  }

  ingress {
    from_port = 0
    protocol  = "-1"
    self      = true
    to_port   = 0
  }

  name   = aws_vpc.eficar_eks_vpc.instance_tenancy
  vpc_id = aws_vpc.next_app_vpc.id
}

resource "aws_security_group" "sg_002859b6be6a77a51" {
  description = "Jenkins-only security group"
  egress {
    cidr_blocks = ["0.0.0.0/0"]
    from_port   = 0
    protocol    = "-1"
    to_port     = 0
  }

  ingress {
    cidr_blocks = ["0.0.0.0/0"]
    description = "80 Port Open"
    from_port   = 80
    protocol    = "tcp"
    to_port     = 80
  }

  ingress {
    cidr_blocks = ["121.157.229.23/32"]
    description = "Administrator Desktop TCP"
    from_port   = 8080
    protocol    = "tcp"
    to_port     = 8080
  }

  ingress {
    cidr_blocks = ["121.157.229.26/32"]
    description = "Administrator Desktop SSH"
    from_port   = 22
    protocol    = "tcp"
    to_port     = 22
  }

  ingress {
    cidr_blocks = ["121.157.229.26/32"]
    from_port   = 8080
    protocol    = "tcp"
    to_port     = 8080
  }

  name   = "jenkins-sg"
  vpc_id = aws_vpc.eficar_infra_vpc.id
}

resource "aws_security_group" "sg_0046f3382fb5bec3d" {
  description = "Security group for Metabase Web Server"
  egress {
    cidr_blocks = ["0.0.0.0/0"]
    from_port   = 0
    protocol    = "-1"
    to_port     = 0
  }

  ingress {
    cidr_blocks = ["0.0.0.0/0"]
    from_port   = 80
    protocol    = "tcp"
    to_port     = 80
  }

  name   = "metabase-sg"
  vpc_id = aws_vpc.eficar_eks_vpc.id
}

resource "aws_security_group" "sg_00d9823f8e4f86de3" {
  description = "intern-sg"
  egress {
    cidr_blocks = ["0.0.0.0/0"]
    from_port   = 0
    protocol    = "-1"
    to_port     = 0
  }

  ingress {
    cidr_blocks = ["0.0.0.0/0"]
    from_port   = 80
    protocol    = "tcp"
    to_port     = 80
  }

  ingress {
    cidr_blocks = ["0.0.0.0/0"]
    from_port   = 22
    protocol    = "tcp"
    to_port     = 22
  }

  name   = "intern-sg"
  vpc_id = aws_vpc.eficar_infra_vpc.id
}

resource "aws_security_group" "sg_011871c96e3a7a06d" {
  description = "launch-wizard-5 created 2025-05-20T00:08:49.667Z"
  egress {
    cidr_blocks = ["0.0.0.0/0"]
    from_port   = 0
    protocol    = "-1"
    to_port     = 0
  }

  ingress {
    cidr_blocks = ["0.0.0.0/0"]
    from_port   = 80
    protocol    = "tcp"
    to_port     = 80
  }

  ingress {
    cidr_blocks = ["0.0.0.0/0"]
    from_port   = 22
    protocol    = "tcp"
    to_port     = 22
  }

  name   = "launch-wizard-5"
  vpc_id = aws_vpc.eficar_infra_vpc.id
}

resource "aws_security_group" "sg_01457d39a116bf27c" {
  description = "EFICAR-LOAD-BALANCER-ALB"
  egress {
    cidr_blocks = ["0.0.0.0/0"]
    from_port   = 0
    protocol    = "-1"
    to_port     = 0
  }

  ingress {
    cidr_blocks = ["0.0.0.0/0"]
    from_port   = 0
    protocol    = "-1"
    to_port     = 0
  }

  name   = "EFICAR-LOAD-BALANCER-ALB"
  vpc_id = aws_vpc.eficar_eks_vpc.id
}

resource "aws_security_group" "sg_019e489c046058b73" {
  description = "launch-wizard-2 created 2025-03-27T05:58:45.912Z"
  egress {
    cidr_blocks = ["0.0.0.0/0"]
    from_port   = 0
    protocol    = "-1"
    to_port     = 0
  }

  ingress {
    cidr_blocks = ["121.157.229.26/32"]
    from_port   = 3389
    protocol    = "tcp"
    to_port     = 3389
  }

  ingress {
    cidr_blocks = ["121.157.229.23/32", "54.180.9.102/32", "43.202.96.100/32"]
    from_port   = 80
    protocol    = "tcp"
    to_port     = 80
  }

  name   = "launch-wizard-2"
  vpc_id = aws_vpc.eficar_infra_vpc.id
}

resource "aws_security_group" "sg_02f240f41bf5c90f4" {
  description = "EFICAR-NODE-GROUP-SG"
  egress {
    cidr_blocks = ["0.0.0.0/0"]
    from_port   = 0
    protocol    = "-1"
    to_port     = 0
  }

  ingress {
    from_port       = 443
    protocol        = "tcp"
    security_groups = ["sg-0b0f1af65da1aa63e"]
    to_port         = 443
  }

  ingress {
    cidr_blocks = ["0.0.0.0/0"]
    from_port   = 0
    protocol    = "-1"
    self        = true
    to_port     = 0
  }

  name   = aws_iam_role.eficar_node_group.name
  vpc_id = aws_vpc.eficar_eks_vpc.id
}

resource "aws_security_group" "sg_02fe9f716693eac72" {
  description = "launch-wizard-4 created 2025-05-19T23:59:30.122Z"
  egress {
    cidr_blocks = ["0.0.0.0/0"]
    from_port   = 0
    protocol    = "-1"
    to_port     = 0
  }

  ingress {
    cidr_blocks = ["121.157.229.23/32"]
    from_port   = 3389
    protocol    = "tcp"
    to_port     = 3389
  }

  ingress {
    cidr_blocks = ["121.157.229.23/32"]
    from_port   = 80
    protocol    = "tcp"
    to_port     = 80
  }

  name   = "launch-wizard-4"
  vpc_id = aws_vpc.eficar_infra_vpc.id
}

resource "aws_security_group" "sg_032a025cbc7b8ee1e" {
  description = "default VPC security group"
  egress {
    cidr_blocks = ["0.0.0.0/0"]
    from_port   = 0
    protocol    = "-1"
    to_port     = 0
  }

  ingress {
    from_port = 0
    protocol  = "-1"
    self      = true
    to_port   = 0
  }

  name   = "default"
  vpc_id = aws_vpc.eficar_eks_vpc.id
}

resource "aws_security_group" "sg_032a42ec2d358b0a9" {
  tags = {
    "elbv2.k8s.aws/cluster"    = aws_eks_cluster.eficar_cluster.id
    "ingress.k8s.aws/resource" = "ManagedLBSecurityGroup"
    "ingress.k8s.aws/stack"    = "eficar/dev-alb-ingress"
  }

  tags_all = {
    "elbv2.k8s.aws/cluster"    = "EFICAR-CLUSTER"
    "ingress.k8s.aws/resource" = "ManagedLBSecurityGroup"
    "ingress.k8s.aws/stack"    = "eficar/dev-alb-ingress"
  }

  description = "[k8s] Managed SecurityGroup for LoadBalancer"
  egress {
    cidr_blocks = ["0.0.0.0/0"]
    from_port   = 0
    protocol    = "-1"
    to_port     = 0
  }

  ingress {
    cidr_blocks = ["0.0.0.0/0"]
    from_port   = 80
    protocol    = "tcp"
    to_port     = 80
  }

  ingress {
    cidr_blocks = ["0.0.0.0/0"]
    from_port   = 443
    protocol    = "tcp"
    to_port     = 443
  }

  name   = "k8s-eficar-devalbin-46d80ded15"
  vpc_id = aws_vpc.eficar_eks_vpc.id
}

resource "aws_security_group" "sg_03953694db39c4aaa" {
  tags = {
    eks                  = "EFICAR-NODE-GROUP"
    "eks:nodegroup-name" = aws_iam_role.eficar_node_group.name
  }

  tags_all = {
    eks                  = "EFICAR-NODE-GROUP"
    "eks:nodegroup-name" = "EFICAR-NODE-GROUP"
  }

  description = "Security group for all nodes in the nodeGroup to allow SSH access"
  egress {
    cidr_blocks = ["0.0.0.0/0"]
    from_port   = 0
    protocol    = "-1"
    to_port     = 0
  }

  ingress {
    from_port       = 22
    protocol        = "tcp"
    security_groups = ["sg-02f240f41bf5c90f4"]
    to_port         = 22
  }

  name   = "eks-remoteAccess-70c8f4bc-971d-c3b2-7fe0-d44be7826f0b"
  vpc_id = aws_vpc.eficar_eks_vpc.id
}

resource "aws_security_group" "sg_039bcd9c876253cf0" {
  description = "launch-wizard-3 created 2025-04-15T06:35:18.335Z"
  egress {
    cidr_blocks = ["0.0.0.0/0"]
    from_port   = 0
    protocol    = "-1"
    to_port     = 0
  }

  ingress {
    cidr_blocks = ["121.157.229.23/32"]
    from_port   = 3389
    protocol    = "tcp"
    to_port     = 3389
  }

  ingress {
    cidr_blocks = ["121.157.229.23/32"]
    from_port   = 80
    protocol    = "tcp"
    to_port     = 80
  }

  name   = "launch-wizard-3"
  vpc_id = aws_vpc.eficar_external_vendor_estimate_vpc.id
}

resource "aws_security_group" "sg_044a2c07f4b3304c4" {
  description = "launch-wizard-18 created 2026-01-13T08:18:24.894Z"
  egress {
    cidr_blocks = ["0.0.0.0/0"]
    from_port   = 0
    protocol    = "-1"
    to_port     = 0
  }

  ingress {
    cidr_blocks = ["0.0.0.0/0"]
    from_port   = 22
    protocol    = "tcp"
    to_port     = 22
  }

  name   = "launch-wizard-18"
  vpc_id = aws_vpc.eficar_infra_vpc.id
}

resource "aws_security_group" "sg_04b1521271b4a27fd" {
  description = "default VPC security group"
  egress {
    cidr_blocks = ["0.0.0.0/0"]
    from_port   = 0
    protocol    = "-1"
    to_port     = 0
  }

  ingress {
    from_port = 0
    protocol  = "-1"
    self      = true
    to_port   = 0
  }

  name   = aws_vpc.eficar_eks_vpc.instance_tenancy
  vpc_id = aws_vpc.eficar_external_vendor_estimate_vpc.id
}

resource "aws_security_group" "sg_055be7369c9d3bd1e" {
  tags = {
    "elbv2.k8s.aws/cluster"  = aws_eks_cluster.eficar_cluster.id
    "elbv2.k8s.aws/resource" = "backend-sg"
  }

  tags_all = {
    "elbv2.k8s.aws/cluster"  = "EFICAR-CLUSTER"
    "elbv2.k8s.aws/resource" = "backend-sg"
  }

  description = "[k8s] Shared Backend SecurityGroup for LoadBalancer"
  egress {
    cidr_blocks = ["0.0.0.0/0"]
    from_port   = 0
    protocol    = "-1"
    to_port     = 0
  }

  name   = "k8s-traffic-EFICARCLUSTER-34a2d1a5d1"
  vpc_id = aws_vpc.eficar_eks_vpc.id
}

resource "aws_security_group" "sg_064c42512a635d82f" {
  description = "launch-wizard-11 created 2025-06-10T07:01:12.287Z"
  egress {
    cidr_blocks = ["0.0.0.0/0"]
    from_port   = 0
    protocol    = "-1"
    to_port     = 0
  }

  ingress {
    cidr_blocks = ["121.157.229.26/32", "219.255.196.35/32", "203.233.111.63/32"]
    from_port   = 3389
    protocol    = "tcp"
    to_port     = 3389
  }

  ingress {
    cidr_blocks = ["121.157.229.26/32"]
    from_port   = 80
    protocol    = "tcp"
    to_port     = 80
  }

  ingress {
    cidr_blocks = ["121.157.229.26/32"]
    from_port   = 8000
    protocol    = "tcp"
    to_port     = 8000
  }

  name   = "launch-wizard-11"
  vpc_id = aws_vpc.eficar_infra_vpc.id
}

resource "aws_security_group" "sg_0726de4f50626bfcc" {
  description = "launch-wizard-9 created 2025-06-05T07:41:14.618Z"
  egress {
    cidr_blocks = ["0.0.0.0/0"]
    from_port   = 0
    protocol    = "-1"
    to_port     = 0
  }

  ingress {
    cidr_blocks = ["121.157.229.23/32"]
    from_port   = 22
    protocol    = "tcp"
    to_port     = 22
  }

  ingress {
    cidr_blocks = ["121.157.229.23/32"]
    from_port   = 3389
    protocol    = "tcp"
    to_port     = 3389
  }

  ingress {
    cidr_blocks = ["121.157.229.23/32"]
    from_port   = 80
    protocol    = "tcp"
    to_port     = 80
  }

  name   = "launch-wizard-9"
  vpc_id = aws_vpc.eficar_infra_vpc.id
}

resource "aws_security_group" "sg_07f1ed3b6bad0e795" {
  description = "launch-wizard-15 created 2025-12-09T07:46:56.018Z"
  egress {
    cidr_blocks = ["0.0.0.0/0"]
    from_port   = 0
    protocol    = "-1"
    to_port     = 0
  }

  ingress {
    cidr_blocks = ["54.180.151.69/32"]
    description = "Agent Collector TCP"
    from_port   = 9991
    protocol    = "tcp"
    to_port     = 9993
  }

  ingress {
    cidr_blocks = ["121.157.229.26/32"]
    description = "company_ip_connect"
    from_port   = 22
    protocol    = "tcp"
    to_port     = 22
  }

  ingress {
    cidr_blocks = ["121.157.229.26/32"]
    description = "company_ip_connect"
    from_port   = 8080
    protocol    = "tcp"
    to_port     = 8080
  }

  ingress {
    cidr_blocks = ["54.180.151.69/32"]
    description = "Agent Collector UDP"
    from_port   = 9991
    protocol    = "udp"
    to_port     = 9993
  }

  name   = "launch-wizard-15"
  vpc_id = aws_vpc.eficar_infra_vpc.id
}

resource "aws_security_group" "sg_087c1d0cb24ac303b" {
  description = "DocDB"
  egress {
    cidr_blocks = ["0.0.0.0/0"]
    from_port   = 0
    protocol    = "-1"
    to_port     = 0
  }

  ingress {
    cidr_blocks = ["0.0.0.0/0"]
    from_port   = 0
    protocol    = "-1"
    to_port     = 0
  }

  ingress {
    cidr_blocks = ["0.0.0.0/0"]
    from_port   = 27017
    protocol    = "tcp"
    to_port     = 27017
  }

  name   = "EFICAR-DOC-DB-SG"
  vpc_id = aws_vpc.eficar_eks_vpc.id
}

resource "aws_security_group" "sg_08ce6ed570aa5170a" {
  description = "launch-wizard-19 created 2026-02-19T01:58:47.968Z"
  egress {
    cidr_blocks = ["0.0.0.0/0"]
    from_port   = 0
    protocol    = "-1"
    to_port     = 0
  }

  ingress {
    cidr_blocks = ["121.157.229.26/32"]
    description = "admin 8080 port"
    from_port   = 8080
    protocol    = "tcp"
    to_port     = 8080
  }

  ingress {
    cidr_blocks = ["121.157.229.26/32"]
    description = "admin desktop ssh"
    from_port   = 22
    protocol    = "tcp"
    to_port     = 22
  }

  ingress {
    from_port        = 80
    ipv6_cidr_blocks = ["::/0"]
    protocol         = "tcp"
    to_port          = 80
  }

  ingress {
    cidr_blocks = ["0.0.0.0/0"]
    description = "default http 80"
    from_port   = 80
    protocol    = "tcp"
    to_port     = 80
  }

  ingress {
    cidr_blocks      = ["0.0.0.0/0"]
    from_port        = 443
    ipv6_cidr_blocks = ["::/0"]
    protocol         = "tcp"
    to_port          = 443
  }

  name   = "launch-wizard-19"
  vpc_id = aws_vpc.eficar_infra_vpc.id
}

resource "aws_security_group" "sg_08e2da5e1270a9968" {
  description = "RDS"
  egress {
    cidr_blocks = ["0.0.0.0/0"]
    from_port   = 0
    protocol    = "-1"
    to_port     = 0
  }

  ingress {
    cidr_blocks     = ["10.0.0.0/16"]
    from_port       = 5432
    protocol        = "tcp"
    security_groups = ["sg-0046f3382fb5bec3d"]
    to_port         = 5432
  }

  ingress {
    cidr_blocks = ["0.0.0.0/0"]
    from_port   = 0
    protocol    = "-1"
    to_port     = 0
  }

  name   = "EFICAR-RDS-SG"
  vpc_id = aws_vpc.eficar_eks_vpc.id
}

resource "aws_security_group" "sg_090400e58b6fe3427" {
  description = "launch-wizard-16 created 2026-01-01T23:55:31.569Z"
  egress {
    cidr_blocks = ["0.0.0.0/0"]
    from_port   = 0
    protocol    = "-1"
    to_port     = 0
  }

  ingress {
    cidr_blocks = ["0.0.0.0/0"]
    from_port   = 80
    protocol    = "tcp"
    to_port     = 80
  }

  ingress {
    cidr_blocks = ["121.157.229.26/32"]
    from_port   = 22
    protocol    = "tcp"
    to_port     = 22
  }

  name   = "launch-wizard-16"
  vpc_id = aws_vpc.eficar_infra_vpc.id
}

resource "aws_security_group" "sg_0904bab694c868e43" {
  description = "launch-wizard-17 created 2026-01-13T08:12:42.205Z"
  egress {
    cidr_blocks = ["0.0.0.0/0"]
    from_port   = 0
    protocol    = "-1"
    to_port     = 0
  }

  ingress {
    cidr_blocks = ["0.0.0.0/0"]
    from_port   = 22
    protocol    = "tcp"
    to_port     = 22
  }

  name   = "launch-wizard-17"
  vpc_id = aws_vpc.eficar_infra_vpc.id
}

resource "aws_security_group" "sg_0a219b7b2d92f3887" {
  description = "launch-wizard-13 created 2025-11-13T05:51:55.312Z"
  egress {
    cidr_blocks = ["0.0.0.0/0"]
    from_port   = 0
    protocol    = "-1"
    to_port     = 0
  }

  ingress {
    cidr_blocks = ["121.157.229.26/32", "219.255.196.35/32"]
    from_port   = 22
    protocol    = "tcp"
    to_port     = 22
  }

  ingress {
    cidr_blocks = ["0.0.0.0/0"]
    from_port   = 80
    protocol    = "tcp"
    to_port     = 80
  }

  name   = "launch-wizard-13"
  vpc_id = aws_vpc.eficar_infra_vpc.id
}

resource "aws_security_group" "sg_0b0f1af65da1aa63e" {
  description = "EKS-CONTROLL-PLANE"
  egress {
    cidr_blocks = ["0.0.0.0/0"]
    from_port   = 0
    protocol    = "-1"
    to_port     = 0
  }

  ingress {
    from_port       = 443
    protocol        = "tcp"
    security_groups = ["sg-0c37c595bca62803e", "sg-02f240f41bf5c90f4"]
    to_port         = 443
  }

  name   = "EFICAR-EKS-CTRL-NODE"
  vpc_id = aws_vpc.eficar_eks_vpc.id
}

resource "aws_security_group" "sg_0b466c9dbe4f1a6ab" {
  description = "launch-wizard-12 created 2025-08-07T06:51:58.659Z"
  egress {
    cidr_blocks = ["0.0.0.0/0"]
    from_port   = 0
    protocol    = "-1"
    to_port     = 0
  }

  ingress {
    cidr_blocks = ["0.0.0.0/0"]
    from_port   = 80
    protocol    = "tcp"
    to_port     = 80
  }

  ingress {
    cidr_blocks = ["0.0.0.0/0"]
    from_port   = 443
    protocol    = "tcp"
    to_port     = 443
  }

  ingress {
    cidr_blocks = ["121.157.229.26/32"]
    from_port   = 22
    protocol    = "tcp"
    to_port     = 22
  }

  name   = "launch-wizard-12"
  vpc_id = aws_vpc.eficar_infra_vpc.id
}

resource "aws_security_group" "sg_0bae146694e0db527" {
  description = "efichub-security-group created 2025-05-20T12:58:14.450Z"
  egress {
    cidr_blocks = ["0.0.0.0/0"]
    from_port   = 0
    protocol    = "-1"
    to_port     = 0
  }

  ingress {
    cidr_blocks = ["0.0.0.0/0"]
    from_port   = 3000
    protocol    = "tcp"
    to_port     = 3000
  }

  ingress {
    cidr_blocks = ["0.0.0.0/0"]
    from_port   = 22
    protocol    = "tcp"
    to_port     = 22
  }

  ingress {
    cidr_blocks      = ["0.0.0.0/0"]
    from_port        = 80
    ipv6_cidr_blocks = ["::/0"]
    protocol         = "tcp"
    to_port          = 80
  }

  ingress {
    cidr_blocks      = ["0.0.0.0/0"]
    from_port        = 443
    ipv6_cidr_blocks = ["::/0"]
    protocol         = "tcp"
    to_port          = 443
  }

  name   = "efichub-security-group"
  vpc_id = aws_vpc.eficar_next_app_vpc.id
}

resource "aws_security_group" "sg_0c0b7091f7acaf2d4" {
  description = "launch-wizard-6 created 2025-05-20T08:35:06.303Z"
  egress {
    cidr_blocks = ["0.0.0.0/0"]
    from_port   = 0
    protocol    = "-1"
    to_port     = 0
  }

  ingress {
    cidr_blocks = ["0.0.0.0/0"]
    from_port   = 22
    protocol    = "tcp"
    to_port     = 22
  }

  ingress {
    cidr_blocks      = ["0.0.0.0/0"]
    from_port        = 80
    ipv6_cidr_blocks = ["::/0"]
    protocol         = "tcp"
    to_port          = 80
  }

  ingress {
    cidr_blocks      = ["0.0.0.0/0"]
    from_port        = 443
    ipv6_cidr_blocks = ["::/0"]
    protocol         = "tcp"
    to_port          = 443
  }

  name   = "launch-wizard-6"
  vpc_id = aws_vpc.eficar_external_vendor_estimate_vpc.id
}

resource "aws_security_group" "sg_0c37c595bca62803e" {
  description = "EFICAR-EKS-BASTION"
  egress {
    from_port       = 443
    protocol        = "tcp"
    security_groups = ["sg-0b0f1af65da1aa63e"]
    to_port         = 443
  }

  egress {
    cidr_blocks = ["0.0.0.0/0"]
    from_port   = 0
    protocol    = "-1"
    to_port     = 0
  }

  ingress {
    cidr_blocks = ["0.0.0.0/0"]
    from_port   = 22
    protocol    = "tcp"
    to_port     = 22
  }

  name   = "EFICAR-BASTION-HOST"
  vpc_id = aws_vpc.eficar_eks_vpc.id
}

resource "aws_security_group" "sg_0c5935a2f1875aef7" {
  description = "launch-wizard-10 created 2025-06-05T07:59:04.970Z"
  egress {
    cidr_blocks = ["0.0.0.0/0"]
    from_port   = 0
    protocol    = "-1"
    to_port     = 0
  }

  ingress {
    cidr_blocks = ["219.255.196.35/32", "121.157.229.26/32"]
    from_port   = 3389
    protocol    = "tcp"
    to_port     = 3389
  }

  ingress {
    cidr_blocks = ["121.157.229.23/32"]
    from_port   = 22
    protocol    = "tcp"
    to_port     = 22
  }

  ingress {
    cidr_blocks = ["43.201.250.46/32"]
    description = "aos-eficar-parts-mall-ec2"
    from_port   = 80
    protocol    = "tcp"
    to_port     = 80
  }

  ingress {
    cidr_blocks = ["121.157.229.23/32", "54.180.9.102/32", "43.202.96.100/32", "3.36.118.74/32", "43.203.200.250/32", "13.125.19.55/32", "219.255.196.35/32", "13.125.63.147/32", "121.157.229.26/32", "13.125.184.32/32", "3.35.14.61/32"]
    from_port   = 80
    protocol    = "tcp"
    to_port     = 80
  }

  ingress {
    cidr_blocks = ["3.35.54.92/32"]
    description = "Jenkins IP"
    from_port   = 80
    protocol    = "tcp"
    to_port     = 80
  }

  ingress {
    cidr_blocks = ["3.36.108.89/32"]
    description = "expected-parts"
    from_port   = 80
    protocol    = "tcp"
    to_port     = 80
  }

  ingress {
    cidr_blocks = ["43.201.61.8/32"]
    description = "Next-Admin-Allow"
    from_port   = 80
    protocol    = "tcp"
    to_port     = 80
  }

  ingress {
    cidr_blocks = ["3.38.244.236/32"]
    description = "Next-Admin-Allow-Dev"
    from_port   = 0
    protocol    = "tcp"
    to_port     = 0
  }

  name   = "launch-wizard-10"
  vpc_id = aws_vpc.eficar_infra_vpc.id
}

resource "aws_security_group" "sg_0ca1736e08cfe1cb4" {
  tags = {
    "elbv2.k8s.aws/cluster"    = aws_eks_cluster.eficar_cluster.id
    "ingress.k8s.aws/resource" = "ManagedLBSecurityGroup"
    "ingress.k8s.aws/stack"    = aws_db_instance.eficar_prod.username
  }

  tags_all = {
    "elbv2.k8s.aws/cluster"    = "EFICAR-CLUSTER"
    "ingress.k8s.aws/resource" = "ManagedLBSecurityGroup"
    "ingress.k8s.aws/stack"    = "eficar"
  }

  description = "[k8s] Managed SecurityGroup for LoadBalancer"
  egress {
    cidr_blocks = ["0.0.0.0/0"]
    from_port   = 0
    protocol    = "-1"
    to_port     = 0
  }

  ingress {
    cidr_blocks = ["0.0.0.0/0"]
    from_port   = 80
    protocol    = "tcp"
    to_port     = 80
  }

  ingress {
    cidr_blocks = ["0.0.0.0/0"]
    from_port   = 443
    protocol    = "tcp"
    to_port     = 443
  }

  name   = "k8s-eficar-19ae4707c8"
  vpc_id = aws_vpc.eficar_eks_vpc.id
}

resource "aws_security_group" "sg_0d114a3686392cc46" {
  description = "kafka-sg"
  egress {
    cidr_blocks = ["0.0.0.0/0"]
    from_port   = 0
    protocol    = "-1"
    to_port     = 0
  }

  ingress {
    cidr_blocks = ["121.157.229.26/32"]
    from_port   = 22
    protocol    = "tcp"
    to_port     = 22
  }

  ingress {
    cidr_blocks = ["0.0.0.0/0"]
    from_port   = 9092
    protocol    = "tcp"
    to_port     = 9092
  }

  name   = "kafka-sg"
  vpc_id = aws_vpc.eficar_infra_vpc.id
}

resource "aws_security_group" "sg_0de33149ad4a8e5b3" {
  description = "default VPC security group"
  egress {
    cidr_blocks = ["0.0.0.0/0"]
    from_port   = 0
    protocol    = "-1"
    to_port     = 0
  }

  ingress {
    from_port = 0
    protocol  = "-1"
    self      = true
    to_port   = 0
  }

  name   = aws_vpc.eficar_eks_vpc.instance_tenancy
  vpc_id = aws_vpc.eficar_infra_vpc.id
}

resource "aws_security_group" "sg_0dedf161dfb5e547a" {
  description = "default VPC security group"
  egress {
    cidr_blocks = ["0.0.0.0/0"]
    from_port   = 0
    protocol    = "-1"
    to_port     = 0
  }

  ingress {
    from_port = 0
    protocol  = "-1"
    self      = true
    to_port   = 0
  }

  name   = aws_vpc.eficar_eks_vpc.instance_tenancy
  vpc_id = aws_vpc.eficar_next_app_vpc.id
}

resource "aws_security_group" "sg_0e3c28e5a7a26c36c" {
  description = "launch-wizard-7 created 2025-06-02T02:39:48.150Z"
  egress {
    cidr_blocks = ["0.0.0.0/0"]
    from_port   = 0
    protocol    = "-1"
    to_port     = 0
  }

  ingress {
    cidr_blocks = ["121.157.229.23/32"]
    from_port   = 3389
    protocol    = "tcp"
    to_port     = 3389
  }

  name   = "launch-wizard-7"
  vpc_id = aws_vpc.eficar_external_vendor_estimate_vpc.id
}

resource "aws_security_group" "sg_0ed09cdc821b9c80c" {
  description = "launch-wizard-20 created 2026-02-25T08:00:53.988Z"
  egress {
    cidr_blocks = ["0.0.0.0/0"]
    from_port   = 0
    protocol    = "-1"
    to_port     = 0
  }

  ingress {
    cidr_blocks = ["0.0.0.0/0"]
    from_port   = 80
    protocol    = "tcp"
    to_port     = 80
  }

  ingress {
    cidr_blocks = ["0.0.0.0/0"]
    from_port   = 3389
    protocol    = "tcp"
    to_port     = 3389
  }

  ingress {
    cidr_blocks = ["0.0.0.0/0"]
    from_port   = 443
    protocol    = "tcp"
    to_port     = 443
  }

  name   = "launch-wizard-20"
  vpc_id = aws_vpc.eficar_external_vendor_estimate_vpc.id
}

resource "aws_security_group" "sg_0eeb9cb621893f528" {
  description = "launch-wizard-21 created 2026-02-25T09:11:24.509Z"
  egress {
    cidr_blocks = ["0.0.0.0/0"]
    from_port   = 0
    protocol    = "-1"
    to_port     = 0
  }

  ingress {
    cidr_blocks = ["0.0.0.0/0"]
    from_port   = 80
    protocol    = "tcp"
    to_port     = 80
  }

  ingress {
    cidr_blocks = ["0.0.0.0/0"]
    from_port   = 3389
    protocol    = "tcp"
    to_port     = 3389
  }

  name   = "launch-wizard-21"
  vpc_id = aws_vpc.eficar_infra_vpc.id
}

resource "aws_security_group" "sg_0f22f408af82b816e" {
  description = "launch-wizard-14 created 2025-12-09T07:43:14.563Z"
  egress {
    cidr_blocks = ["0.0.0.0/0"]
    from_port   = 0
    protocol    = "-1"
    to_port     = 0
  }

  ingress {
    cidr_blocks = ["121.157.229.26/32"]
    from_port   = 22
    protocol    = "tcp"
    to_port     = 22
  }

  ingress {
    cidr_blocks = ["0.0.0.0/0"]
    from_port   = 9092
    protocol    = "tcp"
    to_port     = 9092
  }

  name   = "launch-wizard-14"
  vpc_id = aws_vpc.eficar_infra_vpc.id
}

resource "aws_security_group" "sg_0f2e3b5ae48004781" {
  description = "launch-wizard-8 created 2025-06-02T02:50:16.538Z"
  egress {
    cidr_blocks = ["0.0.0.0/0"]
    from_port   = 0
    protocol    = "-1"
    to_port     = 0
  }

  ingress {
    cidr_blocks = ["121.157.229.26/32"]
    from_port   = 3389
    protocol    = "tcp"
    to_port     = 3389
  }

  ingress {
    cidr_blocks = ["121.157.229.26/32"]
    from_port   = 80
    protocol    = "tcp"
    to_port     = 80
  }

  name   = "launch-wizard-8"
  vpc_id = aws_vpc.eficar_infra_vpc.id
}

resource "aws_security_group" "sg_0f554c7f4b9af1209" {
  description = "launch-wizard-14 created 2025-12-08T01:55:26.366Z"
  egress {
    cidr_blocks = ["0.0.0.0/0"]
    from_port   = 0
    protocol    = "-1"
    to_port     = 0
  }

  ingress {
    cidr_blocks = ["219.255.196.35/32", "121.157.229.26/32"]
    from_port   = 22
    protocol    = "tcp"
    to_port     = 22
  }

  ingress {
    cidr_blocks      = ["0.0.0.0/0"]
    from_port        = 80
    ipv6_cidr_blocks = ["::/0"]
    protocol         = "tcp"
    to_port          = 80
  }

  ingress {
    cidr_blocks      = ["0.0.0.0/0"]
    from_port        = 443
    ipv6_cidr_blocks = ["::/0"]
    protocol         = "tcp"
    to_port          = 443
  }

  name   = "next-sg"
  vpc_id = aws_vpc.eficar_infra_vpc.id
}

resource "aws_security_group" "sg_0fb18f4e9bf2c648b" {
  description = "eficar-external-estimate-security-group created 2025-02-07T22:38:52.884Z"
  egress {
    cidr_blocks = ["0.0.0.0/0"]
    from_port   = 0
    protocol    = "-1"
    to_port     = 0
  }

  ingress {
    cidr_blocks = ["0.0.0.0/0"]
    from_port   = 80
    protocol    = "tcp"
    to_port     = 80
  }

  ingress {
    cidr_blocks = ["0.0.0.0/0"]
    from_port   = 22
    protocol    = "tcp"
    to_port     = 22
  }

  ingress {
    cidr_blocks = ["0.0.0.0/0"]
    from_port   = 443
    protocol    = "tcp"
    to_port     = 443
  }

  name   = "eficar-external-estimate-security-group"
  vpc_id = aws_vpc.eficar_external_vendor_estimate_vpc.id
}
