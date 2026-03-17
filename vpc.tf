resource "aws_eip" "eipalloc_002108f0be12ad558" {
  network_border_group = aws_s3_bucket.eficlens_bucket.region
  network_interface    = "eni-0ca91b99f08182e75"
  public_ipv4_pool     = "amazon"

}

resource "aws_eip" "eipalloc_00b5a74000e573e14" {
  network_border_group = aws_s3_bucket.eficlens_bucket.region
  network_interface    = "eni-06d0f86aa58599385"
  public_ipv4_pool     = "amazon"

}

resource "aws_eip" "eipalloc_0153e612a8313f20d" {
  network_border_group = aws_s3_bucket.eficlens_bucket.region
  network_interface    = "eni-064a5e9c517e7bdd3"
  public_ipv4_pool     = "amazon"

}

resource "aws_eip" "eipalloc_015a6384c5ab6fdb3" {
  instance             = "i-0c8e60a04a154c362"
  network_border_group = aws_s3_bucket.eficlens_bucket.region
  network_interface    = "eni-0f4d0f86268808cd5"
  public_ipv4_pool     = "amazon"
}

resource "aws_eip" "eipalloc_02d31c912acaf5fb1" {
  network_border_group = aws_s3_bucket.eficlens_bucket.region
  network_interface    = "eni-086295562c5e94d95"
  public_ipv4_pool     = "amazon"
  
}

resource "aws_eip" "eipalloc_03a37a70798aeb1ff" {
  network_border_group = aws_s3_bucket.eficlens_bucket.region
  public_ipv4_pool     = "amazon"

}

resource "aws_eip" "eipalloc_03e23edc082f839a9" {
  network_border_group = aws_s3_bucket.eficlens_bucket.region
  network_interface    = "eni-0cc0c8447e58c9bda"
  public_ipv4_pool     = "amazon"
 
}

resource "aws_eip" "eipalloc_05ef2f7518b7f20da" {
  network_border_group = aws_s3_bucket.eficlens_bucket.region
  network_interface    = "eni-02856a0ff64888221"
  public_ipv4_pool     = "amazon"

}

resource "aws_eip" "eipalloc_065ba2f56c690ce79" {
  network_border_group = aws_s3_bucket.eficlens_bucket.region
  network_interface    = "eni-0cbeab714427ea851"
  public_ipv4_pool     = "amazon"
  
}

resource "aws_eip" "eipalloc_068182d6f5f33bc55" {
  network_border_group = aws_s3_bucket.eficlens_bucket.region
  network_interface    = "eni-0b97f8bf41c24441f"
  public_ipv4_pool     = "amazon"
  
}

resource "aws_eip" "eipalloc_07580a933b5c90d51" {
  network_border_group = aws_s3_bucket.eficlens_bucket.region
  network_interface    = aws_nat_gateway.eficar_pub_nat_gw.network_interface_id
  public_ipv4_pool     = "amazon"

}

resource "aws_eip" "eipalloc_076b85057714f78ae" {
  network_border_group = aws_s3_bucket.eficlens_bucket.region
  network_interface    = "eni-04f4f2020e5ca26c9"
  public_ipv4_pool     = "amazon"
  
}

resource "aws_eip" "eipalloc_07fed8b52d133a3e8" {
  network_border_group = aws_s3_bucket.eficlens_bucket.region
  network_interface    = "eni-08a58407562ee202a"
  public_ipv4_pool     = "amazon"

}

resource "aws_eip" "eipalloc_08d4acea79830e307" {
  network_border_group = aws_s3_bucket.eficlens_bucket.region
  network_interface    = "eni-08871fcc296b953de"
  public_ipv4_pool     = "amazon"
 
}

resource "aws_eip" "eipalloc_093946a941d2dc004" {
  network_border_group = aws_s3_bucket.eficlens_bucket.region
  network_interface    = "eni-031912498cad9f5a0"
  public_ipv4_pool     = "amazon"
 
}

resource "aws_eip" "eipalloc_09c94cf18eacbf7c1" {
  network_border_group = aws_s3_bucket.eficlens_bucket.region
  public_ipv4_pool     = "amazon"
 
}

resource "aws_eip" "eipalloc_0a5a2b548428e4272" {
  network_border_group = aws_s3_bucket.eficlens_bucket.region
  network_interface    = "eni-0fb7ce7425c52c97e"
  public_ipv4_pool     = "amazon"
  
}

resource "aws_eip" "eipalloc_0c2f620edd1bbac7a" {
  network_border_group = aws_s3_bucket.eficlens_bucket.region
  network_interface    = "eni-05f3b5a630156f506"
  public_ipv4_pool     = "amazon"
  
}

resource "aws_eip" "eipalloc_0d794c15935ff784f" {
  network_border_group = aws_s3_bucket.eficlens_bucket.region
  network_interface    = "eni-036d7bddf4e47bb0f"
  public_ipv4_pool     = "amazon"
  
}

resource "aws_eip" "eipalloc_0dcd99c991ed9ed15" {
  network_border_group = aws_s3_bucket.eficlens_bucket.region
  network_interface    = "eni-0e107604fdd598e58"
  public_ipv4_pool     = "amazon"
 
}

resource "aws_eip" "eipalloc_0e2792a71a3d0c665" {
  network_border_group = aws_s3_bucket.eficlens_bucket.region
  network_interface    = "eni-096a0e25fc619f0fb"
  public_ipv4_pool     = "amazon"
  
}

resource "aws_eip" "eipalloc_0e578d492314e631e" {
  network_border_group = aws_s3_bucket.eficlens_bucket.region
  network_interface    = "eni-0387d02e3ed23bef0"
  public_ipv4_pool     = "amazon"
  
}

resource "aws_eip" "eipalloc_0eb3f8d5ef99a7053" {
  network_border_group = aws_s3_bucket.eficlens_bucket.region
  network_interface    = "eni-07629317fa2af5d50"
  public_ipv4_pool     = "amazon"

}

resource "aws_eip" "eipalloc_0f18b3c6bba4496c8" {
  instance             = "i-005bcb0e42977fbd0"
  network_border_group = aws_s3_bucket.eficlens_bucket.region
  network_interface    = "eni-0d75c4b0f8263dba1"
  public_ipv4_pool     = "amazon"
  
}

resource "aws_internet_gateway" "eficar_admin_next_app_dev_igw" {
  tags = {
    Name = "eficar-admin-next-app-dev-igw"
  }

  tags_all = {
    Name = "eficar-admin-next-app-dev-igw"
  }

  vpc_id = aws_vpc.eficar_next_app_vpc.id
}

resource "aws_internet_gateway" "eficar_external_vendor_estimate_igw" {
  tags = {
    Name = "eficar-external-vendor-estimate-igw"
  }

  tags_all = {
    Name = "eficar-external-vendor-estimate-igw"
  }

  vpc_id = aws_vpc.eficar_external_vendor_estimate_vpc.id
}

resource "aws_internet_gateway" "eficar_igw" {
  tags = {
    Name = "EFICAR-IGW"
  }

  tags_all = {
    Name = "EFICAR-IGW"
  }

  vpc_id = aws_vpc.eficar_eks_vpc.id
}

resource "aws_internet_gateway" "eficar_window_igw" {
  tags = {
    Name = "eficar-window-igw"
  }

  tags_all = {
    Name = "eficar-window-igw"
  }

  vpc_id = aws_vpc.eficar_infra_vpc.id
}

resource "aws_internet_gateway" "next_app_igw" {
  tags = {
    Name = "next-app-igw"
  }

  tags_all = {
    Name = "next-app-igw"
  }

  vpc_id = aws_vpc.next_app_vpc.id
}

resource "aws_nat_gateway" "eficar_pub_nat_gw" {
  tags = {
    Name = "EFICAR-PUB-NAT-GW"
  }

  tags_all = {
    Name = "EFICAR-PUB-NAT-GW"
  }

  allocation_id     = "eipalloc-07580a933b5c90d51"
  connectivity_type = "public"
  subnet_id         = aws_subnet.eficar_pub_nat.id
}

resource "aws_route_table" "aos_eficar_parts_mall_rtb" {
  tags = {
    Name = "aos-eficar-parts-mall-rtb"
  }

  tags_all = {
    Name = "aos-eficar-parts-mall-rtb"
  }

  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.eficar_admin_next_app_dev_igw.id
  }

  vpc_id = aws_vpc.eficar_next_app_vpc.id
}

resource "aws_route_table" "eficar_admin_next_app_dev_rtb_private1_ap_northeast_2a" {
  tags = {
    Name = "eficar-admin-next-app-dev-rtb-private1-ap-northeast-2a"
  }

  tags_all = {
    Name = "eficar-admin-next-app-dev-rtb-private1-ap-northeast-2a"
  }

  vpc_id = aws_vpc.eficar_next_app_vpc.id
}

resource "aws_route_table" "eficar_admin_next_app_dev_rtb_private2_ap_northeast_2b" {
  tags = {
    Name = "eficar-admin-next-app-dev-rtb-private2-ap-northeast-2b"
  }

  tags_all = {
    Name = "eficar-admin-next-app-dev-rtb-private2-ap-northeast-2b"
  }

  vpc_id = aws_vpc.eficar_next_app_vpc.id
}

resource "aws_route_table" "eficar_admin_next_app_dev_rtb_public" {
  tags = {
    Name = "eficar-admin-next-app-dev-rtb-public"
  }

  tags_all = {
    Name = "eficar-admin-next-app-dev-rtb-public"
  }

  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.eficar_admin_next_app_dev_igw.id
  }

  vpc_id = aws_vpc.eficar_next_app_vpc.id
}

resource "aws_route_table" "eficar_external_vendor_estimate_rtb_private1_ap_northeast_2a" {
  tags = {
    Name = "eficar-external-vendor-estimate-rtb-private1-ap-northeast-2a"
  }

  tags_all = {
    Name = "eficar-external-vendor-estimate-rtb-private1-ap-northeast-2a"
  }

  vpc_id = aws_vpc.eficar_external_vendor_estimate_vpc.id
}

resource "aws_route_table" "eficar_external_vendor_estimate_rtb_private2_ap_northeast_2b" {
  tags = {
    Name = "eficar-external-vendor-estimate-rtb-private2-ap-northeast-2b"
  }

  tags_all = {
    Name = "eficar-external-vendor-estimate-rtb-private2-ap-northeast-2b"
  }

  vpc_id = aws_vpc.eficar_external_vendor_estimate_vpc.id
}

resource "aws_route_table" "eficar_external_vendor_estimate_rtb_public" {
  tags = {
    Name = "eficar-external-vendor-estimate-rtb-public"
  }

  tags_all = {
    Name = "eficar-external-vendor-estimate-rtb-public"
  }

  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.eficar_external_vendor_estimate_igw.id
  }

  vpc_id = aws_vpc.eficar_external_vendor_estimate_vpc.id
}

resource "aws_route_table" "eficar_igw_route_table" {
  tags = {
    Name = "EFICAR-IGW-ROUTE-TABLE"
  }

  tags_all = {
    Name = "EFICAR-IGW-ROUTE-TABLE"
  }

  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.eficar_igw.id
  }

  route {
    cidr_block                = "10.0.0.0/16"
    vpc_peering_connection_id = aws_vpc_peering_connection.jenkins_database_peering.id
  }

  vpc_id = aws_vpc.eficar_eks_vpc.id
}

resource "aws_route_table" "eficar_nat_route_table" {
  tags = {
    Name = "EFICAR-NAT-ROUTE-TABLE"
  }

  tags_all = {
    Name = "EFICAR-NAT-ROUTE-TABLE"
  }

  route {
    cidr_block                = "10.0.0.0/16"
    vpc_peering_connection_id = aws_vpc_peering_connection.jenkins_database_peering.id
  }

  route {
    cidr_block     = "0.0.0.0/0"
    nat_gateway_id = aws_nat_gateway.eficar_pub_nat_gw.id
  }

  vpc_id = aws_vpc.eficar_eks_vpc.id
}

resource "aws_route_table" "eficar_window_rtb_private1_ap_northeast_2a" {
  tags = {
    Name = "eficar-window-rtb-private1-ap-northeast-2a"
  }

  tags_all = {
    Name = "eficar-window-rtb-private1-ap-northeast-2a"
  }

  vpc_id = aws_vpc.eficar_infra_vpc.id
}

resource "aws_route_table" "eficar_window_rtb_private2_ap_northeast_2b" {
  tags = {
    Name = "eficar-window-rtb-private2-ap-northeast-2b"
  }

  tags_all = {
    Name = "eficar-window-rtb-private2-ap-northeast-2b"
  }

  vpc_id = aws_vpc.eficar_infra_vpc.id
}

resource "aws_route_table" "eficar_window_rtb_public" {
  tags = {
    Name = "eficar-window-rtb-public"
  }

  tags_all = {
    Name = "eficar-window-rtb-public"
  }

  route {
    cidr_block                = "198.168.0.0/16"
    vpc_peering_connection_id = aws_vpc_peering_connection.jenkins_database_peering.id
  }

  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.eficar_window_igw.id
  }

  vpc_id = aws_vpc.eficar_infra_vpc.id
}

resource "aws_route_table" "efichub_rtb" {
  tags = {
    Name = "efichub-rtb"
  }

  tags_all = {
    Name = "efichub-rtb"
  }

  vpc_id = aws_vpc.eficar_next_app_vpc.id
}

resource "aws_route_table" "expected_inventory_rtb" {
  tags = {
    Name = "expected_inventory_rtb"
  }

  tags_all = {
    Name = "expected_inventory_rtb"
  }

  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.eficar_admin_next_app_dev_igw.id
  }

  vpc_id = aws_vpc.eficar_next_app_vpc.id
}

resource "aws_route_table" "next_app_routing_table" {
  tags = {
    Name = "next-app-routing-table"
  }

  tags_all = {
    Name = "next-app-routing-table"
  }

  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.next_app_igw.id
  }

  vpc_id = aws_vpc.next_app_vpc.id
}

resource "aws_route_table" "rtb_0a279bbad330e6a4c" {
  vpc_id = aws_vpc.eficar_infra_vpc.id
}

resource "aws_route_table" "rtb_0efcacb56b4226706" {
  vpc_id = aws_vpc.eficar_external_vendor_estimate_vpc.id
}

resource "aws_subnet" "GlodT" {
  tags = {
    Name                                   = "EFICAR-PRIVATE-EKS"
    "kubernetes.io/cluster/EFICAR-CLUSTER" = "shared"
    "kubernetes.io/role/internal-elb"      = "1"
  }

  tags_all = {
    Name                                   = "EFICAR-PRIVATE-EKS"
    "kubernetes.io/cluster/EFICAR-CLUSTER" = "shared"
    "kubernetes.io/role/internal-elb"      = "1"
  }

  availability_zone                   = "ap-northeast-2b"
  cidr_block                          = "198.168.50.0/24"
  private_dns_hostname_type_on_launch = "ip-name"
  vpc_id                              = aws_vpc.eficar_eks_vpc.id
}

resource "aws_subnet" "ZxWtq" {
  tags = {
    Name                                   = "EFICAR-PRIVATE-EKS"
    "kubernetes.io/cluster/EFICAR-CLUSTER" = "shared"
    "kubernetes.io/role/internal-elb"      = "1"
  }

  tags_all = {
    Name                                   = "EFICAR-PRIVATE-EKS"
    "kubernetes.io/cluster/EFICAR-CLUSTER" = "shared"
    "kubernetes.io/role/internal-elb"      = "1"
  }

  availability_zone                   = "ap-northeast-2a"
  cidr_block                          = "198.168.30.0/24"
  private_dns_hostname_type_on_launch = "ip-name"
  vpc_id                              = aws_vpc.eficar_eks_vpc.id
}

resource "aws_subnet" "aos_eficar_parts_mall_svn_01" {
  tags = {
    Name = "aos-eficar-parts-mall-svn-01"
  }

  tags_all = {
    Name = "aos-eficar-parts-mall-svn-01"
  }

  availability_zone                   = "ap-northeast-2a"
  cidr_block                          = "10.0.0.64/28"
  private_dns_hostname_type_on_launch = "ip-name"
  vpc_id                              = aws_vpc.eficar_next_app_vpc.id
}

resource "aws_subnet" "aos_eficar_parts_mall_svn_02" {
  tags = {
    Name = "aos-eficar-parts-mall-svn-02"
  }

  tags_all = {
    Name = "aos-eficar-parts-mall-svn-02"
  }

  availability_zone                   = aws_db_instance.eficar_prod.availability_zone
  cidr_block                          = "10.0.0.192/26"
  private_dns_hostname_type_on_launch = "ip-name"
  vpc_id                              = aws_vpc.eficar_next_app_vpc.id
}

resource "aws_subnet" "eficar_admin_next_app_subnet_private1_ap_northeast_2a" {
  tags = {
    Name = "eficar-admin-next-app-subnet-private1-ap-northeast-2a"
  }

  tags_all = {
    Name = "eficar-admin-next-app-subnet-private1-ap-northeast-2a"
  }

  availability_zone                   = "ap-northeast-2a"
  cidr_block                          = "10.0.0.128/28"
  private_dns_hostname_type_on_launch = "ip-name"
  vpc_id                              = aws_vpc.eficar_next_app_vpc.id
}

resource "aws_subnet" "eficar_admin_next_app_subnet_private2_ap_northeast_2b" {
  tags = {
    Name = "eficar-admin-next-app-subnet-private2-ap-northeast-2b"
  }

  tags_all = {
    Name = "eficar-admin-next-app-subnet-private2-ap-northeast-2b"
  }

  availability_zone_id                = "apne2-az2"
  cidr_block                          = "10.0.0.144/28"
  private_dns_hostname_type_on_launch = "ip-name"
  vpc_id                              = aws_vpc.eficar_next_app_vpc.id
}

resource "aws_subnet" "eficar_admin_next_app_subnet_public1_ap_northeast_2a" {
  tags = {
    Name = "eficar-admin-next-app-subnet-public1-ap-northeast-2a"
  }

  tags_all = {
    Name = "eficar-admin-next-app-subnet-public1-ap-northeast-2a"
  }

  availability_zone                   = "ap-northeast-2a"
  cidr_block                          = "10.0.0.0/28"
  private_dns_hostname_type_on_launch = "ip-name"
  vpc_id                              = aws_vpc.eficar_next_app_vpc.id
}

resource "aws_subnet" "eficar_admin_next_app_subnet_public2_ap_northeast_2b" {
  tags = {
    Name = "eficar-admin-next-app-subnet-public2-ap-northeast-2b"
  }

  tags_all = {
    Name = "eficar-admin-next-app-subnet-public2-ap-northeast-2b"
  }

  availability_zone                   = aws_db_instance.eficar_prod.availability_zone
  cidr_block                          = "10.0.0.16/28"
  private_dns_hostname_type_on_launch = "ip-name"
  vpc_id                              = aws_vpc.eficar_next_app_vpc.id
}

resource "aws_subnet" "eficar_expected_parts_client_01" {
  tags = {
    Name = "eficar-expected-parts-client-01"
  }

  tags_all = {
    Name = "eficar-expected-parts-client-01"
  }

  availability_zone                   = "ap-northeast-2a"
  cidr_block                          = "10.3.32.0/20"
  private_dns_hostname_type_on_launch = "ip-name"
  vpc_id                              = aws_vpc.eficar_next_app_vpc.id
}

resource "aws_subnet" "eficar_expected_parts_client_02" {
  tags = {
    Name = "eficar-expected-parts-client-02"
  }

  tags_all = {
    Name = "eficar-expected-parts-client-02"
  }

  availability_zone_id                = "apne2-az2"
  cidr_block                          = "10.3.0.0/19"
  private_dns_hostname_type_on_launch = "ip-name"
  vpc_id                              = aws_vpc.eficar_next_app_vpc.id
}

resource "aws_subnet" "eficar_external_vendor_estimate_subnet_private1_ap_northeast_2a" {
  tags = {
    Name = "eficar-external-vendor-estimate-subnet-private1-ap-northeast-2a"
  }

  tags_all = {
    Name = "eficar-external-vendor-estimate-subnet-private1-ap-northeast-2a"
  }

  availability_zone                   = "ap-northeast-2a"
  cidr_block                          = "10.0.128.0/20"
  private_dns_hostname_type_on_launch = "ip-name"
  vpc_id                              = aws_vpc.eficar_external_vendor_estimate_vpc.id
}

resource "aws_subnet" "eficar_external_vendor_estimate_subnet_private2_ap_northeast_2b" {
  tags = {
    Name = "eficar-external-vendor-estimate-subnet-private2-ap-northeast-2b"
  }

  tags_all = {
    Name = "eficar-external-vendor-estimate-subnet-private2-ap-northeast-2b"
  }

  availability_zone                   = aws_db_instance.eficar_prod.availability_zone
  cidr_block                          = "10.0.144.0/20"
  private_dns_hostname_type_on_launch = "ip-name"
  vpc_id                              = aws_vpc.eficar_external_vendor_estimate_vpc.id
}

resource "aws_subnet" "eficar_external_vendor_estimate_subnet_public1_ap_northeast_2a" {
  tags = {
    Name = "eficar-external-vendor-estimate-subnet-public1-ap-northeast-2a"
  }

  tags_all = {
    Name = "eficar-external-vendor-estimate-subnet-public1-ap-northeast-2a"
  }

  availability_zone                   = "ap-northeast-2a"
  cidr_block                          = "10.0.0.0/20"
  private_dns_hostname_type_on_launch = "ip-name"
  vpc_id                              = aws_vpc.eficar_external_vendor_estimate_vpc.id
}

resource "aws_subnet" "eficar_external_vendor_estimate_subnet_public2_ap_northeast_2b" {
  tags = {
    Name = "eficar-external-vendor-estimate-subnet-public2-ap-northeast-2b"
  }

  tags_all = {
    Name = "eficar-external-vendor-estimate-subnet-public2-ap-northeast-2b"
  }

  availability_zone                   = aws_db_instance.eficar_prod.availability_zone
  cidr_block                          = "10.0.16.0/20"
  private_dns_hostname_type_on_launch = "ip-name"
  vpc_id                              = aws_vpc.eficar_external_vendor_estimate_vpc.id
}

resource "aws_subnet" "eficar_private_eks" {
  tags = {
    Name                                   = "EFICAR-PRIVATE-EKS"
    "kubernetes.io/cluster/EFICAR-CLUSTER" = "shared"
    "kubernetes.io/role/internal-elb"      = "1"
  }

  tags_all = {
    Name                                   = "EFICAR-PRIVATE-EKS"
    "kubernetes.io/cluster/EFICAR-CLUSTER" = "shared"
    "kubernetes.io/role/internal-elb"      = "1"
  }

  availability_zone                   = "ap-northeast-2c"
  cidr_block                          = "198.168.40.0/24"
  private_dns_hostname_type_on_launch = "ip-name"
  vpc_id                              = aws_vpc.eficar_eks_vpc.id
}

resource "aws_subnet" "eficar_pub_bastion" {
  tags = {
    Name                                   = "EFICAR-PUB-BASTION"
    "kubernetes.io/cluster/EFICAR-CLUSTER" = "shared"
    "kubernetes.io/role/elb"               = "1"
  }

  tags_all = {
    Name                                   = "EFICAR-PUB-BASTION"
    "kubernetes.io/cluster/EFICAR-CLUSTER" = "shared"
    "kubernetes.io/role/elb"               = "1"
  }

  availability_zone                   = "ap-northeast-2c"
  cidr_block                          = "198.168.20.0/24"
  private_dns_hostname_type_on_launch = "ip-name"
  vpc_id                              = aws_vpc.eficar_eks_vpc.id
}

resource "aws_subnet" "eficar_pub_nat" {
  tags = {
    Name                                   = "EFICAR-PUB-NAT"
    "kubernetes.io/cluster/EFICAR-CLUSTER" = "shared"
    "kubernetes.io/role/elb"               = "1"
  }

  tags_all = {
    Name                                   = "EFICAR-PUB-NAT"
    "kubernetes.io/cluster/EFICAR-CLUSTER" = "shared"
    "kubernetes.io/role/elb"               = "1"
  }

  availability_zone                   = "ap-northeast-2a"
  cidr_block                          = "198.168.10.0/24"
  private_dns_hostname_type_on_launch = "ip-name"
  vpc_id                              = aws_vpc.eficar_eks_vpc.id
}

resource "aws_subnet" "eficar_pub_sub" {
  tags = {
    Name                                   = "EFICAR-PUB-SUB"
    "kubernetes.io/cluster/EFICAR-CLUSTER" = "shared"
    "kubernetes.io/role/elb"               = "1"
  }

  tags_all = {
    Name                                   = "EFICAR-PUB-SUB"
    "kubernetes.io/cluster/EFICAR-CLUSTER" = "shared"
    "kubernetes.io/role/elb"               = "1"
  }

  availability_zone                   = "ap-northeast-2b"
  cidr_block                          = "198.168.60.0/24"
  private_dns_hostname_type_on_launch = "ip-name"
  vpc_id                              = aws_vpc.eficar_eks_vpc.id
}

resource "aws_subnet" "eficar_window_subnet_private1_ap_northeast_2a" {
  tags = {
    Name = "eficar-window-subnet-private1-ap-northeast-2a"
  }

  tags_all = {
    Name = "eficar-window-subnet-private1-ap-northeast-2a"
  }

  availability_zone                   = "ap-northeast-2a"
  cidr_block                          = "10.0.128.0/20"
  private_dns_hostname_type_on_launch = "ip-name"
  vpc_id                              = aws_vpc.eficar_infra_vpc.id
}

resource "aws_subnet" "eficar_window_subnet_private2_ap_northeast_2b" {
  tags = {
    Name = "eficar-window-subnet-private2-ap-northeast-2b"
  }

  tags_all = {
    Name = "eficar-window-subnet-private2-ap-northeast-2b"
  }

  availability_zone                   = aws_db_instance.eficar_prod.availability_zone
  cidr_block                          = "10.0.144.0/20"
  private_dns_hostname_type_on_launch = "ip-name"
  vpc_id                              = aws_vpc.eficar_infra_vpc.id
}

resource "aws_subnet" "eficar_window_subnet_public1_ap_northeast_2a" {
  tags = {
    Name = "eficar-window-subnet-public1-ap-northeast-2a"
  }

  tags_all = {
    Name = "eficar-window-subnet-public1-ap-northeast-2a"
  }

  availability_zone                   = "ap-northeast-2a"
  cidr_block                          = "10.0.0.0/20"
  private_dns_hostname_type_on_launch = "ip-name"
  vpc_id                              = aws_vpc.eficar_infra_vpc.id
}

resource "aws_subnet" "eficar_window_subnet_public2_ap_northeast_2b" {
  tags = {
    Name = "eficar-window-subnet-public2-ap-northeast-2b"
  }

  tags_all = {
    Name = "eficar-window-subnet-public2-ap-northeast-2b"
  }

  availability_zone                   = aws_db_instance.eficar_prod.availability_zone
  cidr_block                          = "10.0.16.0/20"
  private_dns_hostname_type_on_launch = "ip-name"
  vpc_id                              = aws_vpc.eficar_infra_vpc.id
}

resource "aws_subnet" "efichub_subnet_01" {
  tags = {
    Name = "efichub-subnet-01"
  }

  tags_all = {
    Name = "efichub-subnet-01"
  }

  availability_zone                   = "ap-northeast-2a"
  cidr_block                          = "10.2.1.0/24"
  map_public_ip_on_launch             = true
  private_dns_hostname_type_on_launch = "ip-name"
  vpc_id                              = aws_vpc.eficar_next_app_vpc.id
}

resource "aws_subnet" "efichub_subnet_02" {
  tags = {
    Name = "efichub-subnet-02"
  }

  tags_all = {
    Name = "efichub-subnet-02"
  }

  availability_zone                   = aws_db_instance.eficar_prod.availability_zone
  cidr_block                          = "10.2.2.0/24"
  map_public_ip_on_launch             = true
  private_dns_hostname_type_on_launch = "ip-name"
  vpc_id                              = aws_vpc.eficar_next_app_vpc.id
}

resource "aws_subnet" "next_app_subnet" {
  tags = {
    Name = "next-app-subnet"
  }

  tags_all = {
    Name = "next-app-subnet"
  }

  availability_zone                   = "ap-northeast-2a"
  cidr_block                          = "10.0.0.0/24"
  map_public_ip_on_launch             = true
  private_dns_hostname_type_on_launch = "ip-name"
  vpc_id                              = aws_vpc.next_app_vpc.id
}

resource "aws_subnet" "next_app_subnet_2" {
  tags = {
    Name = "next-app-subnet-2"
  }

  tags_all = {
    Name = "next-app-subnet-2"
  }

  availability_zone                   = aws_db_instance.eficar_prod.availability_zone
  cidr_block                          = "10.2.0.0/16"
  map_public_ip_on_launch             = true
  private_dns_hostname_type_on_launch = "ip-name"
  vpc_id                              = aws_vpc.next_app_vpc.id
}

resource "aws_vpc" "eficar_eks_vpc" {
  tags = {
    Name = "EFICAR-EKS-VPC"
  }

  tags_all = {
    Name = "EFICAR-EKS-VPC"
  }

  cidr_block           = "198.168.0.0/16"
  enable_dns_hostnames = true
  enable_dns_support   = true
  instance_tenancy     = "default"
}

resource "aws_vpc" "eficar_external_vendor_estimate_vpc" {
  tags = {
    Name = "eficar-external-vendor-estimate-vpc"
  }

  tags_all = {
    Name = "eficar-external-vendor-estimate-vpc"
  }

  cidr_block           = "10.0.0.0/16"
  enable_dns_hostnames = true
  enable_dns_support   = true
  instance_tenancy     = "default"
}

resource "aws_vpc" "eficar_infra_vpc" {
  tags = {
    Name = "eficar-infra-vpc"
  }

  tags_all = {
    Name = "eficar-infra-vpc"
  }

  cidr_block           = "10.0.0.0/16"
  enable_dns_hostnames = true
  enable_dns_support   = true
  instance_tenancy     = "default"
}

resource "aws_vpc" "eficar_next_app_vpc" {
  tags = {
    Name = "eficar-next-app-vpc"
  }

  tags_all = {
    Name = "eficar-next-app-vpc"
  }

  cidr_block           = "10.0.0.0/24"
  enable_dns_hostnames = true
  enable_dns_support   = true
  instance_tenancy     = "default"
}

resource "aws_vpc" "next_app_vpc" {
  tags = {
    Name         = "next-app-vpc"
    next-app-vpc = ""
  }

  tags_all = {
    Name         = "next-app-vpc"
    next-app-vpc = ""
  }

  cidr_block           = "10.0.0.0/24"
  enable_dns_hostnames = true
  enable_dns_support   = true
  instance_tenancy     = "default"
}

resource "aws_vpc_endpoint" "eficar_admin_next_app_dev_vpce_s3" {
  tags = {
    Name = "eficar-admin-next-app-dev-vpce-s3"
  }

  tags_all = {
    Name = "eficar-admin-next-app-dev-vpce-s3"
  }

  policy            = "{\"Statement\":[{\"Action\":\"*\",\"Effect\":\"Allow\",\"Principal\":\"*\",\"Resource\":\"*\"}],\"Version\":\"2008-10-17\"}"
  route_table_ids   = [aws_route_table.eficar_admin_next_app_dev_rtb_private2_ap_northeast_2b.id, aws_route_table.eficar_admin_next_app_dev_rtb_private1_ap_northeast_2a.id]
  service_name      = "com.amazonaws.ap-northeast-2.s3"
  vpc_endpoint_type = "Gateway"
  vpc_id            = aws_vpc.eficar_next_app_vpc.id
}

resource "aws_vpc_endpoint" "eficar_external_vendor_estimate_vpce_s3" {
  tags = {
    Name = "eficar-external-vendor-estimate-vpce-s3"
  }

  tags_all = {
    Name = "eficar-external-vendor-estimate-vpce-s3"
  }

  policy            = "{\"Statement\":[{\"Action\":\"*\",\"Effect\":\"Allow\",\"Principal\":\"*\",\"Resource\":\"*\"}],\"Version\":\"2008-10-17\"}"
  route_table_ids   = [aws_route_table.eficar_external_vendor_estimate_rtb_private2_ap_northeast_2b.id, aws_route_table.eficar_external_vendor_estimate_rtb_private1_ap_northeast_2a.id]
  service_name      = "com.amazonaws.ap-northeast-2.s3"
  vpc_endpoint_type = "Gateway"
  vpc_id            = aws_vpc.eficar_external_vendor_estimate_vpc.id
}

resource "aws_vpc_endpoint" "eficar_s3_endpoint" {
  tags = {
    Name = "EFICAR-S3-ENDPOINT"
  }

  tags_all = {
    Name = "EFICAR-S3-ENDPOINT"
  }

  policy            = "{\"Statement\":[{\"Action\":\"*\",\"Effect\":\"Allow\",\"Principal\":\"*\",\"Resource\":\"*\"}],\"Version\":\"2008-10-17\"}"
  route_table_ids   = [aws_route_table.eficar_nat_route_table.id]
  service_name      = "com.amazonaws.ap-northeast-2.s3"
  vpc_endpoint_type = "Gateway"
  vpc_id            = aws_vpc.eficar_eks_vpc.id
}

resource "aws_vpc_endpoint" "eficar_window_vpce_s3" {
  tags = {
    Name = "eficar-window-vpce-s3"
  }

  tags_all = {
    Name = "eficar-window-vpce-s3"
  }

  policy            = "{\"Statement\":[{\"Action\":\"*\",\"Effect\":\"Allow\",\"Principal\":\"*\",\"Resource\":\"*\"}],\"Version\":\"2008-10-17\"}"
  route_table_ids   = [aws_route_table.eficar_window_rtb_private1_ap_northeast_2a.id, aws_route_table.eficar_window_rtb_private2_ap_northeast_2b.id]
  service_name      = "com.amazonaws.ap-northeast-2.s3"
  vpc_endpoint_type = "Gateway"
  vpc_id            = aws_vpc.eficar_infra_vpc.id
}

resource "aws_vpc_peering_connection" "jenkins_database_peering" {
  tags = {
    Name = "jenkins_database_peering"
  }

  tags_all = {
    Name = "jenkins_database_peering"
  }

  accepter {
    allow_remote_vpc_dns_resolution = true
  }

  peer_owner_id = aws_vpc_endpoint.eficar_admin_next_app_dev_vpce_s3.owner_id
  peer_region   = aws_s3_bucket.eficlens_bucket.region
  peer_vpc_id   = aws_vpc.eficar_eks_vpc.id
  requester {
    allow_remote_vpc_dns_resolution = true
  }

  vpc_id = aws_vpc.eficar_infra_vpc.id
}
