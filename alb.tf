
resource "aws_alb" "arn_aws_elasticloadbalancing_ap_northeast_2_850995566165_loadbalancer_app_aos_parts_mall_alb_85272b52eabad03f" {
  access_logs {
    bucket = ""
  }

  desync_mitigation_mode           = "defensive"
  enable_cross_zone_load_balancing = true
  enable_http2                     = true
  idle_timeout                     = 60
  ip_address_type                  = "ipv4"
  load_balancer_type               = "application"
  name                             = "aos-parts-mall-alb"
  security_groups                  = [aws_security_group.sg_0f554c7f4b9af1209.id]
  

  subnets = [aws_subnet.eficar_window_subnet_public2_ap_northeast_2b.id, aws_subnet.eficar_window_subnet_public1_ap_northeast_2a.id]
}

resource "aws_alb" "arn_aws_elasticloadbalancing_ap_northeast_2_850995566165_loadbalancer_app_efic_connect_alb_a35e9c9d2728cf8a" {
  access_logs {
    bucket = ""
  }

  desync_mitigation_mode           = "defensive"
  enable_cross_zone_load_balancing = true
  enable_http2                     = true
  idle_timeout                     = 60
  ip_address_type                  = "ipv4"
  load_balancer_type               = "application"
  name                             = "efic-connect-alb"
  security_groups                  = [aws_security_group.sg_0f554c7f4b9af1209.id]
  

  subnets = [aws_subnet.eficar_window_subnet_public2_ap_northeast_2b.id, aws_subnet.eficar_window_subnet_public1_ap_northeast_2a.id]
}

resource "aws_alb" "arn_aws_elasticloadbalancing_ap_northeast_2_850995566165_loadbalancer_app_eficar_admin_alb_b2c11dc7d9b8aa6c" {
  access_logs {
    bucket = ""
  }

  desync_mitigation_mode           = "defensive"
  enable_cross_zone_load_balancing = true
  enable_http2                     = true
  idle_timeout                     = 60
  ip_address_type                  = "ipv4"
  load_balancer_type               = "application"
  name                             = "eficar-admin-alb"
  security_groups                  = [aws_security_group.sg_0f554c7f4b9af1209.id]
  

  subnets = ["subnet-014c7d4a842eb0ae2", "subnet-022a9c38628cf4033"]
}

resource "aws_alb" "arn_aws_elasticloadbalancing_ap_northeast_2_850995566165_loadbalancer_app_eficar_forms_alb_0b1a009c9f57dfb7" {
  access_logs {
    bucket = ""
  }

  desync_mitigation_mode           = "defensive"
  enable_cross_zone_load_balancing = true
  enable_http2                     = true
  idle_timeout                     = 60
  ip_address_type                  = "ipv4"
  load_balancer_type               = "application"
  name                             = "eficar-forms-alb"
  security_groups                  = [aws_security_group.sg_0b466c9dbe4f1a6ab.id]

  subnets = [aws_subnet.eficar_window_subnet_public2_ap_northeast_2b.id, aws_subnet.eficar_window_subnet_public1_ap_northeast_2a.id]
}

resource "aws_alb" "arn_aws_elasticloadbalancing_ap_northeast_2_850995566165_loadbalancer_app_eficar_home_alb_cc08735b5575ecc2" {
  access_logs {
    bucket = ""
  }

  desync_mitigation_mode           = "defensive"
  enable_cross_zone_load_balancing = true
  enable_http2                     = true
  idle_timeout                     = 60
  ip_address_type                  = "ipv4"
  load_balancer_type               = "application"
  name                             = "eficar-home-alb"
  security_groups                  = [aws_security_group.sg_0f554c7f4b9af1209.id]
 
  subnets = ["subnet-014c7d4a842eb0ae2", "subnet-022a9c38628cf4033"]
}

resource "aws_alb" "arn_aws_elasticloadbalancing_ap_northeast_2_850995566165_loadbalancer_app_efichub_alb_fcef0c5cfa14f789" {
  access_logs {
    bucket = ""
  }

  desync_mitigation_mode           = "defensive"
  enable_cross_zone_load_balancing = true
  enable_http2                     = true
  idle_timeout                     = 60
  ip_address_type                  = "ipv4"
  load_balancer_type               = "application"
  name                             = "efichub-alb"
  security_groups                  = [aws_security_group.sg_0f554c7f4b9af1209.id]
  
  subnets = ["subnet-014c7d4a842eb0ae2", "subnet-022a9c38628cf4033"]
}

resource "aws_alb" "arn_aws_elasticloadbalancing_ap_northeast_2_850995566165_loadbalancer_app_expected_parts_alb_cdd52cc2e73e7017" {
  access_logs {
    bucket = ""
  }

  desync_mitigation_mode           = "defensive"
  enable_cross_zone_load_balancing = true
  enable_http2                     = true
  idle_timeout                     = 60
  ip_address_type                  = "ipv4"
  load_balancer_type               = "application"
  name                             = "expected-parts-alb"
  security_groups                  = [aws_security_group.sg_0f554c7f4b9af1209.id]
 
  subnets = ["subnet-014c7d4a842eb0ae2", "subnet-022a9c38628cf4033"]
}

resource "aws_alb" "arn_aws_elasticloadbalancing_ap_northeast_2_850995566165_loadbalancer_app_k8s_eficar_bd357ef5a1_0435ab82296afee8" {
  tags = {
    "elbv2.k8s.aws/cluster"    = aws_eks_cluster.eficar_cluster.id
    "ingress.k8s.aws/resource" = "LoadBalancer"
    "ingress.k8s.aws/stack"    = aws_db_instance.eficar_prod.username
  }

  tags_all = {
    "elbv2.k8s.aws/cluster"    = "EFICAR-CLUSTER"
    "ingress.k8s.aws/resource" = "LoadBalancer"
    "ingress.k8s.aws/stack"    = "eficar"
  }

  access_logs {
    bucket = ""
  }

  desync_mitigation_mode           = "defensive"
  enable_cross_zone_load_balancing = true
  enable_http2                     = true
  idle_timeout                     = 60
  ip_address_type                  = "ipv4"
  load_balancer_type               = "application"
  name                             = "k8s-eficar-bd357ef5a1"
  security_groups                  = [aws_security_group.sg_0ca1736e08cfe1cb4.id, aws_security_group.sg_055be7369c9d3bd1e.id]
  
  subnets = ["subnet-0c6ba72a8e15eb23e", "subnet-0c877a879c29c75ec", "subnet-0406c4117920bf3eb"]
}

resource "aws_alb" "arn_aws_elasticloadbalancing_ap_northeast_2_850995566165_loadbalancer_app_test_efic_connect_alb_5a0f202f8b1b2b86" {
  access_logs {
    bucket = ""
  }

  desync_mitigation_mode           = "defensive"
  enable_cross_zone_load_balancing = true
  enable_http2                     = true
  idle_timeout                     = 60
  ip_address_type                  = "ipv4"
  load_balancer_type               = "application"
  name                             = "TEST-efic-connect-alb"
  security_groups                  = [aws_security_group.sg_08ce6ed570aa5170a.id]

  subnets = [aws_subnet.eficar_window_subnet_public2_ap_northeast_2b.id, aws_subnet.eficar_window_subnet_public1_ap_northeast_2a.id]
}

resource "aws_alb_listener" "arn_aws_elasticloadbalancing_ap_northeast_2_850995566165_listener_app_aos_parts_mall_alb_85272b52eabad03f_a690de6c8c3cca34" {
  certificate_arn = "arn:aws:acm:ap-northeast-2:850995566165:certificate/959e7444-5fe9-458c-9128-c4809afa1b3a"
  default_action {
    order            = 1
    target_group_arn = aws_alb_target_group.arn_aws_elasticloadbalancing_ap_northeast_2_850995566165_targetgroup_aos_parts_mall_tg_f89c2621e06cdc68.arn
    type             = "forward"
  }

  load_balancer_arn = aws_alb.arn_aws_elasticloadbalancing_ap_northeast_2_850995566165_loadbalancer_app_aos_parts_mall_alb_85272b52eabad03f.arn
  port              = 443
  protocol          = "HTTPS"
  ssl_policy        = "ELBSecurityPolicy-TLS13-1-2-Res-PQ-2025-09"
}

resource "aws_alb_listener" "arn_aws_elasticloadbalancing_ap_northeast_2_850995566165_listener_app_aos_parts_mall_alb_85272b52eabad03f_c5fe0ca7f748a008" {
  default_action {
    order            = 1
    target_group_arn = aws_alb_target_group.arn_aws_elasticloadbalancing_ap_northeast_2_850995566165_targetgroup_aos_parts_mall_tg_f89c2621e06cdc68.arn
    type             = "forward"
  }

  load_balancer_arn = aws_alb.arn_aws_elasticloadbalancing_ap_northeast_2_850995566165_loadbalancer_app_aos_parts_mall_alb_85272b52eabad03f.arn
  port              = 80
  protocol          = "HTTP"
}

resource "aws_alb_listener" "arn_aws_elasticloadbalancing_ap_northeast_2_850995566165_listener_app_efic_connect_alb_a35e9c9d2728cf8a_1953af4689cd810e" {
  certificate_arn = "arn:aws:acm:ap-northeast-2:850995566165:certificate/a5f75a9e-cc1f-4b08-917a-bb7a7b0237f5"
  default_action {
    order            = 1
    target_group_arn = aws_alb_target_group.arn_aws_elasticloadbalancing_ap_northeast_2_850995566165_targetgroup_efic_connect_tg_c355f96e00a4e956.arn
    type             = "forward"
  }

  load_balancer_arn = aws_alb.arn_aws_elasticloadbalancing_ap_northeast_2_850995566165_loadbalancer_app_efic_connect_alb_a35e9c9d2728cf8a.arn
  port              = 443
  protocol          = "HTTPS"
  ssl_policy        = "ELBSecurityPolicy-TLS13-1-2-Res-PQ-2025-09"
}

resource "aws_alb_listener" "arn_aws_elasticloadbalancing_ap_northeast_2_850995566165_listener_app_efic_connect_alb_a35e9c9d2728cf8a_ee446391da7625fc" {
  default_action {
    order            = 1
    target_group_arn = aws_alb_target_group.arn_aws_elasticloadbalancing_ap_northeast_2_850995566165_targetgroup_efic_connect_tg_c355f96e00a4e956.arn
    type             = "forward"
  }

  load_balancer_arn = aws_alb.arn_aws_elasticloadbalancing_ap_northeast_2_850995566165_loadbalancer_app_efic_connect_alb_a35e9c9d2728cf8a.arn
  port              = 80
  protocol          = "HTTP"
}

resource "aws_alb_listener" "arn_aws_elasticloadbalancing_ap_northeast_2_850995566165_listener_app_eficar_admin_alb_b2c11dc7d9b8aa6c_24c54974b5995df8" {
  certificate_arn = "arn:aws:acm:ap-northeast-2:850995566165:certificate/8e8fc9c8-00f5-4164-b007-82a162906c1a"
  default_action {
    order            = 1
    target_group_arn = aws_alb_target_group.arn_aws_elasticloadbalancing_ap_northeast_2_850995566165_targetgroup_eficar_admin_tg_7b1f6000ff209c32.arn
    type             = "forward"
  }

  load_balancer_arn = aws_alb.arn_aws_elasticloadbalancing_ap_northeast_2_850995566165_loadbalancer_app_eficar_admin_alb_b2c11dc7d9b8aa6c.arn
  port              = 443
  protocol          = "HTTPS"
  ssl_policy        = "ELBSecurityPolicy-TLS13-1-2-Res-PQ-2025-09"
}

resource "aws_alb_listener" "arn_aws_elasticloadbalancing_ap_northeast_2_850995566165_listener_app_eficar_admin_alb_b2c11dc7d9b8aa6c_94fc12990cbe7005" {
  default_action {
    order            = 1
    target_group_arn = aws_alb_target_group.arn_aws_elasticloadbalancing_ap_northeast_2_850995566165_targetgroup_eficar_admin_tg_7b1f6000ff209c32.arn
    type             = "forward"
  }

  load_balancer_arn = aws_alb.arn_aws_elasticloadbalancing_ap_northeast_2_850995566165_loadbalancer_app_eficar_admin_alb_b2c11dc7d9b8aa6c.arn
  port              = 80
  protocol          = "HTTP"
}

resource "aws_alb_listener" "arn_aws_elasticloadbalancing_ap_northeast_2_850995566165_listener_app_eficar_forms_alb_0b1a009c9f57dfb7_95929cdf8bab04f4" {
  default_action {
    target_group_arn = aws_alb_target_group.arn_aws_elasticloadbalancing_ap_northeast_2_850995566165_targetgroup_eficar_forms_target_group_4dc524657bbaaf97.arn
    type             = "forward"
  }

  load_balancer_arn = aws_alb.arn_aws_elasticloadbalancing_ap_northeast_2_850995566165_loadbalancer_app_eficar_forms_alb_0b1a009c9f57dfb7.arn
  port              = 80
  protocol          = "HTTP"
}

resource "aws_alb_listener" "arn_aws_elasticloadbalancing_ap_northeast_2_850995566165_listener_app_eficar_forms_alb_0b1a009c9f57dfb7_991fcdd78ec5d647" {
  certificate_arn = "arn:aws:acm:ap-northeast-2:850995566165:certificate/6d95f34e-707c-4c36-aec5-de85c0b15351"
  default_action {
    target_group_arn = aws_alb_target_group.arn_aws_elasticloadbalancing_ap_northeast_2_850995566165_targetgroup_eficar_forms_target_group_4dc524657bbaaf97.arn
    type             = "forward"
  }

  load_balancer_arn = aws_alb.arn_aws_elasticloadbalancing_ap_northeast_2_850995566165_loadbalancer_app_eficar_forms_alb_0b1a009c9f57dfb7.arn
  port              = 443
  protocol          = "HTTPS"
  ssl_policy        = "ELBSecurityPolicy-TLS13-1-2-Res-2021-06"
}

resource "aws_alb_listener" "arn_aws_elasticloadbalancing_ap_northeast_2_850995566165_listener_app_eficar_home_alb_cc08735b5575ecc2_43ec0e4879b7e2f1" {
  certificate_arn = "arn:aws:acm:ap-northeast-2:850995566165:certificate/40cec240-39a8-4bd2-9f4f-e98bf2d5fecf"
  default_action {
    order            = 1
    target_group_arn = aws_alb_target_group.arn_aws_elasticloadbalancing_ap_northeast_2_850995566165_targetgroup_eficar_home_tg_ecc123b6a6ca6b80.arn
    type             = "forward"
  }

  load_balancer_arn = aws_alb.arn_aws_elasticloadbalancing_ap_northeast_2_850995566165_loadbalancer_app_eficar_home_alb_cc08735b5575ecc2.arn
  port              = 443
  protocol          = "HTTPS"
  ssl_policy        = "ELBSecurityPolicy-TLS13-1-2-Res-PQ-2025-09"
}

resource "aws_alb_listener" "arn_aws_elasticloadbalancing_ap_northeast_2_850995566165_listener_app_eficar_home_alb_cc08735b5575ecc2_46a1c8625024731e" {
  default_action {
    order            = 1
    target_group_arn = aws_alb_target_group.arn_aws_elasticloadbalancing_ap_northeast_2_850995566165_targetgroup_eficar_home_tg_ecc123b6a6ca6b80.arn
    type             = "forward"
  }

  load_balancer_arn = aws_alb.arn_aws_elasticloadbalancing_ap_northeast_2_850995566165_loadbalancer_app_eficar_home_alb_cc08735b5575ecc2.arn
  port              = 80
  protocol          = "HTTP"
}

resource "aws_alb_listener" "arn_aws_elasticloadbalancing_ap_northeast_2_850995566165_listener_app_efichub_alb_fcef0c5cfa14f789_4fa76e0d29a3a072" {
  default_action {
    order            = 1
    target_group_arn = aws_alb_target_group.arn_aws_elasticloadbalancing_ap_northeast_2_850995566165_targetgroup_efichub_tg_f7534625992fa719.arn
    type             = "forward"
  }

  load_balancer_arn = aws_alb.arn_aws_elasticloadbalancing_ap_northeast_2_850995566165_loadbalancer_app_efichub_alb_fcef0c5cfa14f789.arn
  port              = 80
  protocol          = "HTTP"
}

resource "aws_alb_listener" "arn_aws_elasticloadbalancing_ap_northeast_2_850995566165_listener_app_efichub_alb_fcef0c5cfa14f789_64a7f03d1aa3e750" {
  certificate_arn = "arn:aws:acm:ap-northeast-2:850995566165:certificate/50542cfd-3dd3-4a98-a095-e68128f60c4d"
  default_action {
    order            = 1
    target_group_arn = aws_alb_target_group.arn_aws_elasticloadbalancing_ap_northeast_2_850995566165_targetgroup_efichub_tg_f7534625992fa719.arn
    type             = "forward"
  }

  load_balancer_arn = aws_alb.arn_aws_elasticloadbalancing_ap_northeast_2_850995566165_loadbalancer_app_efichub_alb_fcef0c5cfa14f789.arn
  port              = 443
  protocol          = "HTTPS"
  ssl_policy        = "ELBSecurityPolicy-TLS13-1-2-Res-PQ-2025-09"
}

resource "aws_alb_listener" "arn_aws_elasticloadbalancing_ap_northeast_2_850995566165_listener_app_expected_parts_alb_cdd52cc2e73e7017_422f0257d1c2d442" {
  default_action {
    order            = 1
    target_group_arn = aws_alb_target_group.arn_aws_elasticloadbalancing_ap_northeast_2_850995566165_targetgroup_expected_parts_tg_9817573bf3adeec7.arn
    type             = "forward"
  }

  load_balancer_arn = aws_alb.arn_aws_elasticloadbalancing_ap_northeast_2_850995566165_loadbalancer_app_expected_parts_alb_cdd52cc2e73e7017.arn
  port              = 80
  protocol          = "HTTP"
}

resource "aws_alb_listener" "arn_aws_elasticloadbalancing_ap_northeast_2_850995566165_listener_app_expected_parts_alb_cdd52cc2e73e7017_e9710653d6faba0b" {
  certificate_arn = "arn:aws:acm:ap-northeast-2:850995566165:certificate/6bf55efd-1dc2-4481-a13c-94b9baea2652"
  default_action {
    order            = 1
    target_group_arn = aws_alb_target_group.arn_aws_elasticloadbalancing_ap_northeast_2_850995566165_targetgroup_expected_parts_tg_9817573bf3adeec7.arn
    type             = "forward"
  }

  load_balancer_arn = aws_alb.arn_aws_elasticloadbalancing_ap_northeast_2_850995566165_loadbalancer_app_expected_parts_alb_cdd52cc2e73e7017.arn
  port              = 443
  protocol          = "HTTPS"
  ssl_policy        = "ELBSecurityPolicy-TLS13-1-2-Res-PQ-2025-09"
}

resource "aws_alb_listener" "arn_aws_elasticloadbalancing_ap_northeast_2_850995566165_listener_app_k8s_eficar_bd357ef5a1_0435ab82296afee8_ac64f15f63e3247b" {
  tags = {
    "elbv2.k8s.aws/cluster"    = aws_eks_cluster.eficar_cluster.id
    "ingress.k8s.aws/resource" = "443"
    "ingress.k8s.aws/stack"    = aws_db_instance.eficar_prod.username
  }

  tags_all = {
    "elbv2.k8s.aws/cluster"    = "EFICAR-CLUSTER"
    "ingress.k8s.aws/resource" = "443"
    "ingress.k8s.aws/stack"    = "eficar"
  }

  certificate_arn = "arn:aws:acm:ap-northeast-2:850995566165:certificate/3d123ded-120e-4e89-886c-d3fd3ad0e068"
  default_action {
    fixed_response {
      content_type = "text/plain"
      status_code  = "404"
    }

    order = 1
    type  = "fixed-response"
  }

  load_balancer_arn = aws_alb.arn_aws_elasticloadbalancing_ap_northeast_2_850995566165_loadbalancer_app_k8s_eficar_bd357ef5a1_0435ab82296afee8.arn
  port              = 443
  protocol          = "HTTPS"
  ssl_policy        = "ELBSecurityPolicy-2016-08"
}

resource "aws_alb_listener" "arn_aws_elasticloadbalancing_ap_northeast_2_850995566165_listener_app_k8s_eficar_bd357ef5a1_0435ab82296afee8_d52062f4292ed857" {
  tags = {
    "elbv2.k8s.aws/cluster"    = aws_eks_cluster.eficar_cluster.id
    "ingress.k8s.aws/resource" = "80"
    "ingress.k8s.aws/stack"    = aws_db_instance.eficar_prod.username
  }

  tags_all = {
    "elbv2.k8s.aws/cluster"    = "EFICAR-CLUSTER"
    "ingress.k8s.aws/resource" = "80"
    "ingress.k8s.aws/stack"    = "eficar"
  }

  default_action {
    order = 1
    redirect {
      host        = "#{host}"
      path        = "/#{path}"
      port        = "443"
      protocol    = "HTTPS"
      query       = "#{query}"
      status_code = "HTTP_301"
    }

    type = "redirect"
  }

  load_balancer_arn = aws_alb.arn_aws_elasticloadbalancing_ap_northeast_2_850995566165_loadbalancer_app_k8s_eficar_bd357ef5a1_0435ab82296afee8.arn
  port              = 80
  protocol          = "HTTP"
}

resource "aws_alb_listener" "arn_aws_elasticloadbalancing_ap_northeast_2_850995566165_listener_app_test_efic_connect_alb_5a0f202f8b1b2b86_301a9a1012ea0fe4" {
  certificate_arn = "arn:aws:acm:ap-northeast-2:850995566165:certificate/caebeb1e-8537-4b15-9a02-26c783955e7f"
  default_action {
    order            = 1
    target_group_arn = aws_alb_target_group.arn_aws_elasticloadbalancing_ap_northeast_2_850995566165_targetgroup_test_efic_connect_tg_763d2c13dc737d74.arn
    type             = "forward"
  }

  load_balancer_arn = aws_alb.arn_aws_elasticloadbalancing_ap_northeast_2_850995566165_loadbalancer_app_test_efic_connect_alb_5a0f202f8b1b2b86.arn
  port              = 443
  protocol          = "HTTPS"
  ssl_policy        = "ELBSecurityPolicy-TLS13-1-2-Res-PQ-2025-09"
}

resource "aws_alb_listener" "arn_aws_elasticloadbalancing_ap_northeast_2_850995566165_listener_app_test_efic_connect_alb_5a0f202f8b1b2b86_329960ba3bcb7e87" {
  default_action {
    order            = 1
    target_group_arn = aws_alb_target_group.arn_aws_elasticloadbalancing_ap_northeast_2_850995566165_targetgroup_test_efic_connect_tg_763d2c13dc737d74.arn
    type             = "forward"
  }

  load_balancer_arn = aws_alb.arn_aws_elasticloadbalancing_ap_northeast_2_850995566165_loadbalancer_app_test_efic_connect_alb_5a0f202f8b1b2b86.arn
  port              = 80
  protocol          = "HTTP"
}

resource "aws_alb_listener_certificate" "arn_aws_elasticloadbalancing_ap_northeast_2_850995566165_listener_app_aos_parts_mall_alb_85272b52eabad03f_a690de6c8c3cca34_arn_aws_acm_ap_northeast_2_850995566165_certificate_959e7444_5fe9_458c_9128_c4809afa1b3a" {
  certificate_arn = "arn:aws:acm:ap-northeast-2:850995566165:certificate/959e7444-5fe9-458c-9128-c4809afa1b3a"
  listener_arn    = aws_alb_listener.arn_aws_elasticloadbalancing_ap_northeast_2_850995566165_listener_app_aos_parts_mall_alb_85272b52eabad03f_a690de6c8c3cca34.arn
}

resource "aws_alb_listener_certificate" "arn_aws_elasticloadbalancing_ap_northeast_2_850995566165_listener_app_efic_connect_alb_a35e9c9d2728cf8a_1953af4689cd810e_arn_aws_acm_ap_northeast_2_850995566165_certificate_a5f75a9e_cc1f_4b08_917a_bb7a7b0237f5" {
  certificate_arn = "arn:aws:acm:ap-northeast-2:850995566165:certificate/a5f75a9e-cc1f-4b08-917a-bb7a7b0237f5"
  listener_arn    = aws_alb_listener.arn_aws_elasticloadbalancing_ap_northeast_2_850995566165_listener_app_efic_connect_alb_a35e9c9d2728cf8a_1953af4689cd810e.arn
}

resource "aws_alb_listener_certificate" "arn_aws_elasticloadbalancing_ap_northeast_2_850995566165_listener_app_eficar_admin_alb_b2c11dc7d9b8aa6c_24c54974b5995df8_arn_aws_acm_ap_northeast_2_850995566165_certificate_8e8fc9c8_00f5_4164_b007_82a162906c1a" {
  certificate_arn = "arn:aws:acm:ap-northeast-2:850995566165:certificate/8e8fc9c8-00f5-4164-b007-82a162906c1a"
  listener_arn    = aws_alb_listener.arn_aws_elasticloadbalancing_ap_northeast_2_850995566165_listener_app_eficar_admin_alb_b2c11dc7d9b8aa6c_24c54974b5995df8.arn
}

resource "aws_alb_listener_certificate" "arn_aws_elasticloadbalancing_ap_northeast_2_850995566165_listener_app_eficar_forms_alb_0b1a009c9f57dfb7_991fcdd78ec5d647_arn_aws_acm_ap_northeast_2_850995566165_certificate_6d95f34e_707c_4c36_aec5_de85c0b15351" {
  certificate_arn = "arn:aws:acm:ap-northeast-2:850995566165:certificate/6d95f34e-707c-4c36-aec5-de85c0b15351"
  listener_arn    = aws_alb_listener.arn_aws_elasticloadbalancing_ap_northeast_2_850995566165_listener_app_eficar_forms_alb_0b1a009c9f57dfb7_991fcdd78ec5d647.arn
}

resource "aws_alb_listener_certificate" "arn_aws_elasticloadbalancing_ap_northeast_2_850995566165_listener_app_eficar_home_alb_cc08735b5575ecc2_43ec0e4879b7e2f1_arn_aws_acm_ap_northeast_2_850995566165_certificate_40cec240_39a8_4bd2_9f4f_e98bf2d5fecf" {
  certificate_arn = "arn:aws:acm:ap-northeast-2:850995566165:certificate/40cec240-39a8-4bd2-9f4f-e98bf2d5fecf"
  listener_arn    = aws_alb_listener.arn_aws_elasticloadbalancing_ap_northeast_2_850995566165_listener_app_eficar_home_alb_cc08735b5575ecc2_43ec0e4879b7e2f1.arn
}

resource "aws_alb_listener_certificate" "arn_aws_elasticloadbalancing_ap_northeast_2_850995566165_listener_app_efichub_alb_fcef0c5cfa14f789_64a7f03d1aa3e750_arn_aws_acm_ap_northeast_2_850995566165_certificate_50542cfd_3dd3_4a98_a095_e68128f60c4d" {
  certificate_arn = "arn:aws:acm:ap-northeast-2:850995566165:certificate/50542cfd-3dd3-4a98-a095-e68128f60c4d"
  listener_arn    = aws_alb_listener.arn_aws_elasticloadbalancing_ap_northeast_2_850995566165_listener_app_efichub_alb_fcef0c5cfa14f789_64a7f03d1aa3e750.arn
}

resource "aws_alb_listener_certificate" "arn_aws_elasticloadbalancing_ap_northeast_2_850995566165_listener_app_expected_parts_alb_cdd52cc2e73e7017_e9710653d6faba0b_arn_aws_acm_ap_northeast_2_850995566165_certificate_6bf55efd_1dc2_4481_a13c_94b9baea2652" {
  certificate_arn = "arn:aws:acm:ap-northeast-2:850995566165:certificate/6bf55efd-1dc2-4481-a13c-94b9baea2652"
  listener_arn    = aws_alb_listener.arn_aws_elasticloadbalancing_ap_northeast_2_850995566165_listener_app_expected_parts_alb_cdd52cc2e73e7017_e9710653d6faba0b.arn
}

resource "aws_alb_listener_certificate" "arn_aws_elasticloadbalancing_ap_northeast_2_850995566165_listener_app_test_efic_connect_alb_5a0f202f8b1b2b86_301a9a1012ea0fe4_arn_aws_acm_ap_northeast_2_850995566165_certificate_caebeb1e_8537_4b15_9a02_26c783955e7f" {
  certificate_arn = "arn:aws:acm:ap-northeast-2:850995566165:certificate/caebeb1e-8537-4b15-9a02-26c783955e7f"
  listener_arn    = aws_alb_listener.arn_aws_elasticloadbalancing_ap_northeast_2_850995566165_listener_app_test_efic_connect_alb_5a0f202f8b1b2b86_301a9a1012ea0fe4.arn
}

resource "aws_alb_target_group" "arn_aws_elasticloadbalancing_ap_northeast_2_850995566165_targetgroup_aos_parts_mall_tg_f89c2621e06cdc68" {
  deregistration_delay = aws_autoscaling_group.eks_eficar_production_group_9aca5d19_8275_db04_a39c_1d33bad5fd20.default_cooldown
  health_check {
    enabled             = true
    healthy_threshold   = 5
    interval            = 30
    matcher             = "200"
    path                = aws_iam_policy.arn_aws_iam__850995566165_policy_eficar_loki_s3_role.path
    port                = "traffic-port"
    protocol            = "HTTP"
    timeout             = 5
    unhealthy_threshold = 2
  }

  load_balancing_algorithm_type = "round_robin"
  name                          = "aos-parts-mall-tg"
  port                          = 80
  protocol                      = "HTTP"
  protocol_version              = "HTTP1"
  stickiness {
    cookie_duration = 86400
    type            = "lb_cookie"
  }

  target_type = "instance"
  vpc_id      = aws_vpc.eficar_infra_vpc.id
}

resource "aws_alb_target_group" "arn_aws_elasticloadbalancing_ap_northeast_2_850995566165_targetgroup_efic_connect_tg_c355f96e00a4e956" {
  deregistration_delay = aws_autoscaling_group.eks_eficar_production_group_9aca5d19_8275_db04_a39c_1d33bad5fd20.default_cooldown
  health_check {
    enabled             = true
    healthy_threshold   = 5
    interval            = 30
    matcher             = "200"
    path                = aws_iam_policy.arn_aws_iam__850995566165_policy_eficar_loki_s3_role.path
    port                = "traffic-port"
    protocol            = "HTTP"
    timeout             = 5
    unhealthy_threshold = 2
  }

  load_balancing_algorithm_type = "round_robin"
  name                          = "efic-connect-tg"
  port                          = 80
  protocol                      = "HTTP"
  protocol_version              = "HTTP1"
  stickiness {
    cookie_duration = 86400
    type            = "lb_cookie"
  }

  target_type = "instance"
  vpc_id      = aws_vpc.eficar_infra_vpc.id
}

resource "aws_alb_target_group" "arn_aws_elasticloadbalancing_ap_northeast_2_850995566165_targetgroup_eficar_admin_tg_7b1f6000ff209c32" {
  deregistration_delay = aws_autoscaling_group.eks_eficar_production_group_9aca5d19_8275_db04_a39c_1d33bad5fd20.default_cooldown
  health_check {
    enabled             = true
    healthy_threshold   = 5
    interval            = 30
    matcher             = "200"
    path                = aws_iam_policy.arn_aws_iam__850995566165_policy_eficar_loki_s3_role.path
    port                = "traffic-port"
    protocol            = "HTTP"
    timeout             = 5
    unhealthy_threshold = 2
  }

  load_balancing_algorithm_type = "round_robin"
  name                          = "eficar-admin-tg"
  port                          = 80
  protocol                      = "HTTP"
  protocol_version              = "HTTP1"
  stickiness {
    cookie_duration = 86400
    type            = "lb_cookie"
  }

  target_type = "instance"
  vpc_id      = aws_vpc.eficar_infra_vpc.id
}

resource "aws_alb_target_group" "arn_aws_elasticloadbalancing_ap_northeast_2_850995566165_targetgroup_eficar_forms_target_group_4dc524657bbaaf97" {
  deregistration_delay = aws_autoscaling_group.eks_eficar_production_group_9aca5d19_8275_db04_a39c_1d33bad5fd20.default_cooldown
  health_check {
    enabled             = true
    healthy_threshold   = 5
    interval            = 30
    matcher             = "200"
    path                = aws_iam_policy.arn_aws_iam__850995566165_policy_eficar_loki_s3_role.path
    port                = "traffic-port"
    protocol            = "HTTP"
    timeout             = 5
    unhealthy_threshold = 2
  }

  load_balancing_algorithm_type = "round_robin"
  name                          = "eficar-forms-target-group"
  port                          = 80
  protocol                      = "HTTP"
  protocol_version              = "HTTP1"
  stickiness {
    cookie_duration = 86400
    type            = "lb_cookie"
  }

  target_type = "instance"
  vpc_id      = aws_vpc.eficar_infra_vpc.id
}

resource "aws_alb_target_group" "arn_aws_elasticloadbalancing_ap_northeast_2_850995566165_targetgroup_eficar_home_tg_ecc123b6a6ca6b80" {
  deregistration_delay = aws_autoscaling_group.eks_eficar_production_group_9aca5d19_8275_db04_a39c_1d33bad5fd20.default_cooldown
  health_check {
    enabled             = true
    healthy_threshold   = 5
    interval            = 30
    matcher             = "200"
    path                = aws_iam_policy.arn_aws_iam__850995566165_policy_eficar_loki_s3_role.path
    port                = "traffic-port"
    protocol            = "HTTP"
    timeout             = 5
    unhealthy_threshold = 2
  }

  load_balancing_algorithm_type = "round_robin"
  name                          = "eficar-home-tg"
  port                          = 80
  protocol                      = "HTTP"
  protocol_version              = "HTTP1"
  stickiness {
    cookie_duration = 86400
    type            = "lb_cookie"
  }

  target_type = "instance"
  vpc_id      = aws_vpc.eficar_infra_vpc.id
}

resource "aws_alb_target_group" "arn_aws_elasticloadbalancing_ap_northeast_2_850995566165_targetgroup_efichub_tg_f7534625992fa719" {
  deregistration_delay = aws_autoscaling_group.eks_eficar_production_group_9aca5d19_8275_db04_a39c_1d33bad5fd20.default_cooldown
  health_check {
    enabled             = true
    healthy_threshold   = 5
    interval            = 30
    matcher             = "200"
    path                = aws_iam_policy.arn_aws_iam__850995566165_policy_eficar_loki_s3_role.path
    port                = "traffic-port"
    protocol            = "HTTP"
    timeout             = 5
    unhealthy_threshold = 2
  }

  load_balancing_algorithm_type = "round_robin"
  name                          = "efichub-tg"
  port                          = 80
  protocol                      = "HTTP"
  protocol_version              = "HTTP1"
  stickiness {
    cookie_duration = 86400
    type            = "lb_cookie"
  }

  target_type = "instance"
  vpc_id      = aws_vpc.eficar_infra_vpc.id
}

resource "aws_alb_target_group" "arn_aws_elasticloadbalancing_ap_northeast_2_850995566165_targetgroup_expected_parts_tg_9817573bf3adeec7" {
  deregistration_delay = aws_autoscaling_group.eks_eficar_production_group_9aca5d19_8275_db04_a39c_1d33bad5fd20.default_cooldown
  health_check {
    enabled             = true
    healthy_threshold   = 5
    interval            = 30
    matcher             = "200"
    path                = aws_iam_policy.arn_aws_iam__850995566165_policy_eficar_loki_s3_role.path
    port                = "traffic-port"
    protocol            = "HTTP"
    timeout             = 5
    unhealthy_threshold = 2
  }

  load_balancing_algorithm_type = "round_robin"
  name                          = "expected-parts-tg"
  port                          = 80
  protocol                      = "HTTP"
  protocol_version              = "HTTP1"
  stickiness {
    cookie_duration = 86400
    type            = "lb_cookie"
  }

  target_type = "instance"
  vpc_id      = aws_vpc.eficar_infra_vpc.id
}

resource "aws_alb_target_group" "arn_aws_elasticloadbalancing_ap_northeast_2_850995566165_targetgroup_k8s_eficar_admindev_d7ca229639_e713e2a63d8668a7" {
  tags = {
    "elbv2.k8s.aws/cluster"    = "EFICAR-CLUSTER"
    "ingress.k8s.aws/resource" = "eficar/alb-ingress-admin-develop:80"
    "ingress.k8s.aws/stack"    = "eficar"
  }

  tags_all = {
    "elbv2.k8s.aws/cluster"    = aws_eks_cluster.eficar_cluster.id
    "ingress.k8s.aws/resource" = "eficar/alb-ingress-admin-develop:80"
    "ingress.k8s.aws/stack"    = aws_db_instance.eficar_prod.username
  }

  deregistration_delay = aws_autoscaling_group.eks_eficar_production_group_9aca5d19_8275_db04_a39c_1d33bad5fd20.default_cooldown
  health_check {
    enabled             = true
    healthy_threshold   = 2
    interval            = 15
    matcher             = "200"
    path                = "/admin"
    port                = "traffic-port"
    protocol            = "HTTP"
    timeout             = 5
    unhealthy_threshold = 2
  }

  load_balancing_algorithm_type = "round_robin"
  name                          = "k8s-eficar-admindev-d7ca229639"
  port                          = 3000
  protocol                      = "HTTP"
  protocol_version              = "HTTP1"
  stickiness {
    cookie_duration = 86400
    type            = "lb_cookie"
  }

  target_type = "ip"
  vpc_id      = aws_vpc.eficar_eks_vpc.id
}

resource "aws_alb_target_group" "arn_aws_elasticloadbalancing_ap_northeast_2_850995566165_targetgroup_k8s_eficar_adminpro_ab5958ae50_8ab4f02111b810ea" {
  tags = {
    "elbv2.k8s.aws/cluster"    = "EFICAR-CLUSTER"
    "ingress.k8s.aws/resource" = "eficar/alb-ingress-admin-prod:80"
    "ingress.k8s.aws/stack"    = "eficar"
  }

  tags_all = {
    "elbv2.k8s.aws/cluster"    = aws_eks_cluster.eficar_cluster.id
    "ingress.k8s.aws/resource" = "eficar/alb-ingress-admin-prod:80"
    "ingress.k8s.aws/stack"    = aws_db_instance.eficar_prod.username
  }

  deregistration_delay = aws_autoscaling_group.eks_eficar_production_group_9aca5d19_8275_db04_a39c_1d33bad5fd20.default_cooldown
  health_check {
    enabled             = true
    healthy_threshold   = 2
    interval            = 15
    matcher             = "200"
    path                = "/admin"
    port                = "traffic-port"
    protocol            = "HTTP"
    timeout             = 5
    unhealthy_threshold = 2
  }

  load_balancing_algorithm_type = "round_robin"
  name                          = "k8s-eficar-adminpro-ab5958ae50"
  port                          = 3000
  protocol                      = "HTTP"
  protocol_version              = "HTTP1"
  stickiness {
    cookie_duration = 86400
    type            = "lb_cookie"
  }

  target_type = "ip"
  vpc_id      = aws_vpc.eficar_eks_vpc.id
}

resource "aws_alb_target_group" "arn_aws_elasticloadbalancing_ap_northeast_2_850995566165_targetgroup_k8s_eficar_estimate_4811dee6b4_2345b1ac0e98dc4d" {
  tags = {
    "elbv2.k8s.aws/cluster"    = "EFICAR-CLUSTER"
    "ingress.k8s.aws/resource" = "eficar/dev-alb-ingress-estimate-develop:80"
    "ingress.k8s.aws/stack"    = "eficar/dev-alb-ingress"
  }

  tags_all = {
    "elbv2.k8s.aws/cluster"    = aws_eks_cluster.eficar_cluster.id
    "ingress.k8s.aws/resource" = "eficar/dev-alb-ingress-estimate-develop:80"
    "ingress.k8s.aws/stack"    = "eficar/dev-alb-ingress"
  }

  deregistration_delay = aws_autoscaling_group.eks_eficar_production_group_9aca5d19_8275_db04_a39c_1d33bad5fd20.default_cooldown
  health_check {
    enabled             = true
    healthy_threshold   = 2
    interval            = 15
    matcher             = "200"
    path                = "/estimate"
    port                = "traffic-port"
    protocol            = "HTTP"
    timeout             = 5
    unhealthy_threshold = 2
  }

  load_balancing_algorithm_type = "round_robin"
  name                          = "k8s-eficar-estimate-4811dee6b4"
  port                          = 80
  protocol                      = "HTTP"
  protocol_version              = "HTTP1"
  stickiness {
    cookie_duration = 86400
    type            = "lb_cookie"
  }

  target_type = "ip"
  vpc_id      = aws_vpc.eficar_eks_vpc.id
}

resource "aws_alb_target_group" "arn_aws_elasticloadbalancing_ap_northeast_2_850995566165_targetgroup_k8s_eficar_estimate_942d438e69_2667474494a2ab4d" {
  tags = {
    "elbv2.k8s.aws/cluster"    = aws_eks_cluster.eficar_cluster.id
    "ingress.k8s.aws/resource" = "eficar/alb-ingress-estimate-develop:80"
    "ingress.k8s.aws/stack"    = aws_db_instance.eficar_prod.username
  }

  tags_all = {
    "elbv2.k8s.aws/cluster"    = "EFICAR-CLUSTER"
    "ingress.k8s.aws/resource" = "eficar/alb-ingress-estimate-develop:80"
    "ingress.k8s.aws/stack"    = "eficar"
  }

  deregistration_delay = aws_autoscaling_group.eks_eficar_production_group_9aca5d19_8275_db04_a39c_1d33bad5fd20.default_cooldown
  health_check {
    enabled             = true
    healthy_threshold   = 2
    interval            = 15
    matcher             = "200"
    path                = "/estimate"
    port                = "traffic-port"
    protocol            = "HTTP"
    timeout             = 5
    unhealthy_threshold = 2
  }

  load_balancing_algorithm_type = "round_robin"
  name                          = "k8s-eficar-estimate-942d438e69"
  port                          = 3000
  protocol                      = "HTTP"
  protocol_version              = "HTTP1"
  stickiness {
    cookie_duration = 86400
    type            = "lb_cookie"
  }

  target_type = "ip"
  vpc_id      = aws_vpc.eficar_eks_vpc.id
}

resource "aws_alb_target_group" "arn_aws_elasticloadbalancing_ap_northeast_2_850995566165_targetgroup_k8s_eficar_estimate_e20282f359_5027fe405586d308" {
  tags = {
    "elbv2.k8s.aws/cluster"    = "EFICAR-CLUSTER"
    "ingress.k8s.aws/resource" = "eficar/alb-ingress-estimate-prod:80"
    "ingress.k8s.aws/stack"    = "eficar"
  }

  tags_all = {
    "elbv2.k8s.aws/cluster"    = aws_eks_cluster.eficar_cluster.id
    "ingress.k8s.aws/resource" = "eficar/alb-ingress-estimate-prod:80"
    "ingress.k8s.aws/stack"    = aws_db_instance.eficar_prod.username
  }

  deregistration_delay = aws_autoscaling_group.eks_eficar_production_group_9aca5d19_8275_db04_a39c_1d33bad5fd20.default_cooldown
  health_check {
    enabled             = true
    healthy_threshold   = 2
    interval            = 15
    matcher             = "200"
    path                = "/estimate"
    port                = "traffic-port"
    protocol            = "HTTP"
    timeout             = 5
    unhealthy_threshold = 2
  }

  load_balancing_algorithm_type = "round_robin"
  name                          = "k8s-eficar-estimate-e20282f359"
  port                          = 3000
  protocol                      = "HTTP"
  protocol_version              = "HTTP1"
  stickiness {
    cookie_duration = 86400
    type            = "lb_cookie"
  }

  target_type = "ip"
  vpc_id      = aws_vpc.eficar_eks_vpc.id
}

resource "aws_alb_target_group" "arn_aws_elasticloadbalancing_ap_northeast_2_850995566165_targetgroup_k8s_eficar_external_15ae33ec75_ed63799b62cfb2f0" {
  tags = {
    "elbv2.k8s.aws/cluster"    = "EFICAR-CLUSTER"
    "ingress.k8s.aws/resource" = "eficar/alb-ingress-external-develop:80"
    "ingress.k8s.aws/stack"    = "eficar"
  }

  tags_all = {
    "elbv2.k8s.aws/cluster"    = aws_eks_cluster.eficar_cluster.id
    "ingress.k8s.aws/resource" = "eficar/alb-ingress-external-develop:80"
    "ingress.k8s.aws/stack"    = aws_db_instance.eficar_prod.username
  }

  deregistration_delay = aws_autoscaling_group.eks_eficar_production_group_9aca5d19_8275_db04_a39c_1d33bad5fd20.default_cooldown
  health_check {
    enabled             = true
    healthy_threshold   = 2
    interval            = 15
    matcher             = "200"
    path                = "/external"
    port                = "traffic-port"
    protocol            = "HTTP"
    timeout             = 5
    unhealthy_threshold = 2
  }

  load_balancing_algorithm_type = "round_robin"
  name                          = "k8s-eficar-external-15ae33ec75"
  port                          = 3000
  protocol                      = "HTTP"
  protocol_version              = "HTTP1"
  stickiness {
    cookie_duration = 86400
    type            = "lb_cookie"
  }

  target_type = "ip"
  vpc_id      = aws_vpc.eficar_eks_vpc.id
}

resource "aws_alb_target_group" "arn_aws_elasticloadbalancing_ap_northeast_2_850995566165_targetgroup_k8s_eficar_external_55c297ce08_e3bc1b205d18672d" {
  tags = {
    "elbv2.k8s.aws/cluster"    = aws_eks_cluster.eficar_cluster.id
    "ingress.k8s.aws/resource" = "eficar/alb-ingress-external-prod:80"
    "ingress.k8s.aws/stack"    = aws_db_instance.eficar_prod.username
  }

  tags_all = {
    "elbv2.k8s.aws/cluster"    = "EFICAR-CLUSTER"
    "ingress.k8s.aws/resource" = "eficar/alb-ingress-external-prod:80"
    "ingress.k8s.aws/stack"    = "eficar"
  }

  deregistration_delay = aws_autoscaling_group.eks_eficar_production_group_9aca5d19_8275_db04_a39c_1d33bad5fd20.default_cooldown
  health_check {
    enabled             = true
    healthy_threshold   = 2
    interval            = 15
    matcher             = "200"
    path                = "/external"
    port                = "traffic-port"
    protocol            = "HTTP"
    timeout             = 5
    unhealthy_threshold = 2
  }

  load_balancing_algorithm_type = "round_robin"
  name                          = "k8s-eficar-external-55c297ce08"
  port                          = 3000
  protocol                      = "HTTP"
  protocol_version              = "HTTP1"
  stickiness {
    cookie_duration = 86400
    type            = "lb_cookie"
  }

  target_type = "ip"
  vpc_id      = aws_vpc.eficar_eks_vpc.id
}

resource "aws_alb_target_group" "arn_aws_elasticloadbalancing_ap_northeast_2_850995566165_targetgroup_k8s_eficar_notifica_6be7729c46_705fc67e0ed856f7" {
  tags = {
    "elbv2.k8s.aws/cluster"    = "EFICAR-CLUSTER"
    "ingress.k8s.aws/resource" = "eficar/alb-ingress-notifications-develop:80"
    "ingress.k8s.aws/stack"    = "eficar"
  }

  tags_all = {
    "elbv2.k8s.aws/cluster"    = aws_eks_cluster.eficar_cluster.id
    "ingress.k8s.aws/resource" = "eficar/alb-ingress-notifications-develop:80"
    "ingress.k8s.aws/stack"    = aws_db_instance.eficar_prod.username
  }

  deregistration_delay = aws_autoscaling_group.eks_eficar_production_group_9aca5d19_8275_db04_a39c_1d33bad5fd20.default_cooldown
  health_check {
    enabled             = true
    healthy_threshold   = 2
    interval            = 15
    matcher             = "200"
    path                = "/notifications"
    port                = "traffic-port"
    protocol            = "HTTP"
    timeout             = 5
    unhealthy_threshold = 2
  }

  load_balancing_algorithm_type = "round_robin"
  name                          = "k8s-eficar-notifica-6be7729c46"
  port                          = 3000
  protocol                      = "HTTP"
  protocol_version              = "HTTP1"
  stickiness {
    cookie_duration = 86400
    type            = "lb_cookie"
  }

  target_type = "ip"
  vpc_id      = aws_vpc.eficar_eks_vpc.id
}

resource "aws_alb_target_group" "arn_aws_elasticloadbalancing_ap_northeast_2_850995566165_targetgroup_k8s_eficar_notifica_80939bc57b_025dd15b0456847d" {
  tags = {
    "elbv2.k8s.aws/cluster"    = aws_eks_cluster.eficar_cluster.id
    "ingress.k8s.aws/resource" = "eficar/alb-ingress-notifications-prod:80"
    "ingress.k8s.aws/stack"    = aws_db_instance.eficar_prod.username
  }

  tags_all = {
    "elbv2.k8s.aws/cluster"    = "EFICAR-CLUSTER"
    "ingress.k8s.aws/resource" = "eficar/alb-ingress-notifications-prod:80"
    "ingress.k8s.aws/stack"    = "eficar"
  }

  deregistration_delay = aws_autoscaling_group.eks_eficar_production_group_9aca5d19_8275_db04_a39c_1d33bad5fd20.default_cooldown
  health_check {
    enabled             = true
    healthy_threshold   = 2
    interval            = 15
    matcher             = "200"
    path                = "/notifications"
    port                = "traffic-port"
    protocol            = "HTTP"
    timeout             = 5
    unhealthy_threshold = 2
  }

  load_balancing_algorithm_type = "round_robin"
  name                          = "k8s-eficar-notifica-80939bc57b"
  port                          = 3000
  protocol                      = "HTTP"
  protocol_version              = "HTTP1"
  stickiness {
    cookie_duration = 86400
    type            = "lb_cookie"
  }

  target_type = "ip"
  vpc_id      = aws_vpc.eficar_eks_vpc.id
}

resource "aws_alb_target_group" "arn_aws_elasticloadbalancing_ap_northeast_2_850995566165_targetgroup_k8s_eficar_partdeve_d5f6d40e46_3770c948228578d5" {
  tags = {
    "elbv2.k8s.aws/cluster"    = "EFICAR-CLUSTER"
    "ingress.k8s.aws/resource" = "eficar/alb-ingress-part-develop:80"
    "ingress.k8s.aws/stack"    = "eficar"
  }

  tags_all = {
    "elbv2.k8s.aws/cluster"    = aws_eks_cluster.eficar_cluster.id
    "ingress.k8s.aws/resource" = "eficar/alb-ingress-part-develop:80"
    "ingress.k8s.aws/stack"    = aws_db_instance.eficar_prod.username
  }

  deregistration_delay = aws_autoscaling_group.eks_eficar_production_group_9aca5d19_8275_db04_a39c_1d33bad5fd20.default_cooldown
  health_check {
    enabled             = true
    healthy_threshold   = 2
    interval            = 15
    matcher             = "200"
    path                = "/part"
    port                = "traffic-port"
    protocol            = "HTTP"
    timeout             = 5
    unhealthy_threshold = 2
  }

  load_balancing_algorithm_type = "round_robin"
  name                          = "k8s-eficar-partdeve-d5f6d40e46"
  port                          = 3000
  protocol                      = "HTTP"
  protocol_version              = "HTTP1"
  stickiness {
    cookie_duration = 86400
    type            = "lb_cookie"
  }

  target_type = "ip"
  vpc_id      = aws_vpc.eficar_eks_vpc.id
}

resource "aws_alb_target_group" "arn_aws_elasticloadbalancing_ap_northeast_2_850995566165_targetgroup_k8s_eficar_partprod_e689ae2e4f_9f06a5739c17938b" {
  tags = {
    "elbv2.k8s.aws/cluster"    = aws_eks_cluster.eficar_cluster.id
    "ingress.k8s.aws/resource" = "eficar/alb-ingress-part-prod:80"
    "ingress.k8s.aws/stack"    = aws_db_instance.eficar_prod.username
  }

  tags_all = {
    "elbv2.k8s.aws/cluster"    = "EFICAR-CLUSTER"
    "ingress.k8s.aws/resource" = "eficar/alb-ingress-part-prod:80"
    "ingress.k8s.aws/stack"    = "eficar"
  }

  deregistration_delay = aws_autoscaling_group.eks_eficar_production_group_9aca5d19_8275_db04_a39c_1d33bad5fd20.default_cooldown
  health_check {
    enabled             = true
    healthy_threshold   = 2
    interval            = 15
    matcher             = "200"
    path                = "/part"
    port                = "traffic-port"
    protocol            = "HTTP"
    timeout             = 5
    unhealthy_threshold = 2
  }

  load_balancing_algorithm_type = "round_robin"
  name                          = "k8s-eficar-partprod-e689ae2e4f"
  port                          = 3000
  protocol                      = "HTTP"
  protocol_version              = "HTTP1"
  stickiness {
    cookie_duration = 86400
    type            = "lb_cookie"
  }

  target_type = "ip"
  vpc_id      = aws_vpc.eficar_eks_vpc.id
}

resource "aws_alb_target_group" "arn_aws_elasticloadbalancing_ap_northeast_2_850995566165_targetgroup_k8s_grafana_lokistac_70c715dcea_2b5f6a76ce5b4178" {
  tags = {
    "elbv2.k8s.aws/cluster"    = aws_eks_cluster.eficar_cluster.id
    "ingress.k8s.aws/resource" = "grafana/grafana-ingress-loki-stack-grafana:80"
    "ingress.k8s.aws/stack"    = aws_db_instance.eficar_prod.username
  }

  tags_all = {
    "elbv2.k8s.aws/cluster"    = "EFICAR-CLUSTER"
    "ingress.k8s.aws/resource" = "grafana/grafana-ingress-loki-stack-grafana:80"
    "ingress.k8s.aws/stack"    = "eficar"
  }

  deregistration_delay = aws_autoscaling_group.eks_eficar_production_group_9aca5d19_8275_db04_a39c_1d33bad5fd20.default_cooldown
  health_check {
    enabled             = true
    healthy_threshold   = 2
    interval            = 15
    matcher             = "200"
    path                = "/api/health"
    port                = "traffic-port"
    protocol            = "HTTP"
    timeout             = 5
    unhealthy_threshold = 2
  }

  load_balancing_algorithm_type = "round_robin"
  name                          = "k8s-grafana-lokistac-70c715dcea"
  port                          = 3000
  protocol                      = "HTTP"
  protocol_version              = "HTTP1"
  stickiness {
    cookie_duration = 86400
    type            = "lb_cookie"
  }

  target_type = "ip"
  vpc_id      = aws_vpc.eficar_eks_vpc.id
}

resource "aws_alb_target_group" "arn_aws_elasticloadbalancing_ap_northeast_2_850995566165_targetgroup_test_efic_connect_tg_763d2c13dc737d74" {
  deregistration_delay = aws_autoscaling_group.eks_eficar_production_group_9aca5d19_8275_db04_a39c_1d33bad5fd20.default_cooldown
  health_check {
    enabled             = true
    healthy_threshold   = 5
    interval            = 30
    matcher             = "200"
    path                = aws_iam_policy.arn_aws_iam__850995566165_policy_eficar_loki_s3_role.path
    port                = "traffic-port"
    protocol            = "HTTP"
    timeout             = 5
    unhealthy_threshold = 2
  }

  load_balancing_algorithm_type = "round_robin"
  name                          = "TEST-efic-connect-tg"
  port                          = 80
  protocol                      = "HTTP"
  protocol_version              = "HTTP1"
  stickiness {
    cookie_duration = 86400
    type            = "lb_cookie"
  }

  target_type = "instance"
  vpc_id      = aws_vpc.eficar_infra_vpc.id
}

resource "aws_alb_target_group_attachment" "AnJQb" {
  port             = 3000
  target_group_arn = aws_alb_target_group.arn_aws_elasticloadbalancing_ap_northeast_2_850995566165_targetgroup_k8s_eficar_partprod_e689ae2e4f_9f06a5739c17938b.arn
  target_id        = "198.168.40.42"
}

resource "aws_alb_target_group_attachment" "DccQo" {
  port             = 3000
  target_group_arn = aws_alb_target_group.arn_aws_elasticloadbalancing_ap_northeast_2_850995566165_targetgroup_k8s_eficar_external_55c297ce08_e3bc1b205d18672d.arn
  target_id        = "198.168.40.84"
}

resource "aws_alb_target_group_attachment" "GtaEh" {
  port             = 3000
  target_group_arn = aws_alb_target_group.arn_aws_elasticloadbalancing_ap_northeast_2_850995566165_targetgroup_k8s_eficar_adminpro_ab5958ae50_8ab4f02111b810ea.arn
  target_id        = "198.168.30.116"
}

resource "aws_alb_target_group_attachment" "HFsnL" {
  port             = 3000
  target_group_arn = aws_alb_target_group.arn_aws_elasticloadbalancing_ap_northeast_2_850995566165_targetgroup_k8s_eficar_partdeve_d5f6d40e46_3770c948228578d5.arn
  target_id        = "198.168.30.184"
}

resource "aws_alb_target_group_attachment" "KQFPW" {
  port             = 3000
  target_group_arn = aws_alb_target_group.arn_aws_elasticloadbalancing_ap_northeast_2_850995566165_targetgroup_k8s_eficar_notifica_6be7729c46_705fc67e0ed856f7.arn
  target_id        = "198.168.40.254"
}

resource "aws_alb_target_group_attachment" "LpPjf" {
  port             = 3000
  target_group_arn = aws_alb_target_group.arn_aws_elasticloadbalancing_ap_northeast_2_850995566165_targetgroup_k8s_eficar_notifica_80939bc57b_025dd15b0456847d.arn
  target_id        = "198.168.40.235"
}

resource "aws_alb_target_group_attachment" "NieSs" {
  port             = 3000
  target_group_arn = aws_alb_target_group.arn_aws_elasticloadbalancing_ap_northeast_2_850995566165_targetgroup_k8s_grafana_lokistac_70c715dcea_2b5f6a76ce5b4178.arn
  target_id        = "198.168.40.74"
}

resource "aws_alb_target_group_attachment" "QCZSs" {
  port             = 3000
  target_group_arn = aws_alb_target_group.arn_aws_elasticloadbalancing_ap_northeast_2_850995566165_targetgroup_k8s_eficar_estimate_e20282f359_5027fe405586d308.arn
  target_id        = "198.168.40.137"
}

resource "aws_alb_target_group_attachment" "YbvaJ" {
  port             = 3000
  target_group_arn = aws_alb_target_group.arn_aws_elasticloadbalancing_ap_northeast_2_850995566165_targetgroup_k8s_eficar_notifica_80939bc57b_025dd15b0456847d.arn
  target_id        = "198.168.30.77"
}

resource "aws_alb_target_group_attachment" "ZWbgC" {
  port             = 3000
  target_group_arn = aws_alb_target_group.arn_aws_elasticloadbalancing_ap_northeast_2_850995566165_targetgroup_k8s_eficar_external_15ae33ec75_ed63799b62cfb2f0.arn
  target_id        = "198.168.50.120"
}

resource "aws_alb_target_group_attachment" "dLAVO" {
  port             = 3000
  target_group_arn = aws_alb_target_group.arn_aws_elasticloadbalancing_ap_northeast_2_850995566165_targetgroup_k8s_eficar_partprod_e689ae2e4f_9f06a5739c17938b.arn
  target_id        = "198.168.30.159"
}

resource "aws_alb_target_group_attachment" "dpLsH" {
  port             = 3000
  target_group_arn = aws_alb_target_group.arn_aws_elasticloadbalancing_ap_northeast_2_850995566165_targetgroup_k8s_eficar_external_55c297ce08_e3bc1b205d18672d.arn
  target_id        = "198.168.30.222"
}

resource "aws_alb_target_group_attachment" "dwINO" {
  port             = 3000
  target_group_arn = aws_alb_target_group.arn_aws_elasticloadbalancing_ap_northeast_2_850995566165_targetgroup_k8s_eficar_estimate_4811dee6b4_2345b1ac0e98dc4d.arn
  target_id        = "198.168.30.186"
}

resource "aws_alb_target_group_attachment" "gtYcE" {
  port             = 3000
  target_group_arn = aws_alb_target_group.arn_aws_elasticloadbalancing_ap_northeast_2_850995566165_targetgroup_k8s_eficar_admindev_d7ca229639_e713e2a63d8668a7.arn
  target_id        = "198.168.30.42"
}

resource "aws_alb_target_group_attachment" "hyYpz" {
  port             = 3000
  target_group_arn = aws_alb_target_group.arn_aws_elasticloadbalancing_ap_northeast_2_850995566165_targetgroup_k8s_eficar_adminpro_ab5958ae50_8ab4f02111b810ea.arn
  target_id        = "198.168.40.142"
}

resource "aws_alb_target_group_attachment" "i_005bcb0e42977fbd0_80_arn_aws_elasticloadbalancing_ap_northeast_2_850995566165_targetgroup_test_efic_connect_tg_763d2c13dc737d74" {
  port             = 80
  target_group_arn = aws_alb_target_group.arn_aws_elasticloadbalancing_ap_northeast_2_850995566165_targetgroup_test_efic_connect_tg_763d2c13dc737d74.arn
  target_id        = aws_instance._test__efic_connect.id
}

resource "aws_alb_target_group_attachment" "i_02a089282e9b9f5e8_80_arn_aws_elasticloadbalancing_ap_northeast_2_850995566165_targetgroup_efichub_tg_f7534625992fa719" {
  port             = 80
  target_group_arn = aws_alb_target_group.arn_aws_elasticloadbalancing_ap_northeast_2_850995566165_targetgroup_efichub_tg_f7534625992fa719.arn
  target_id        = aws_instance._fe__efichub_client.id
}

resource "aws_alb_target_group_attachment" "i_0590b7740e33d95c6_80_arn_aws_elasticloadbalancing_ap_northeast_2_850995566165_targetgroup_aos_parts_mall_tg_f89c2621e06cdc68" {
  port             = 80
  target_group_arn = aws_alb_target_group.arn_aws_elasticloadbalancing_ap_northeast_2_850995566165_targetgroup_aos_parts_mall_tg_f89c2621e06cdc68.arn
  target_id        = aws_instance._fe__aos_parts_mall.id
}

resource "aws_alb_target_group_attachment" "i_098f59018305ebc5d_80_arn_aws_elasticloadbalancing_ap_northeast_2_850995566165_targetgroup_eficar_home_tg_ecc123b6a6ca6b80" {
  port             = 80
  target_group_arn = aws_alb_target_group.arn_aws_elasticloadbalancing_ap_northeast_2_850995566165_targetgroup_eficar_home_tg_ecc123b6a6ca6b80.arn
  target_id        = aws_instance._fe__eficar_home.id
}

resource "aws_alb_target_group_attachment" "i_0aa7f4a94094e1192_80_arn_aws_elasticloadbalancing_ap_northeast_2_850995566165_targetgroup_eficar_forms_target_group_4dc524657bbaaf97" {
  port             = 80
  target_group_arn = aws_alb_target_group.arn_aws_elasticloadbalancing_ap_northeast_2_850995566165_targetgroup_eficar_forms_target_group_4dc524657bbaaf97.arn
  target_id        = aws_instance._be__eficar_python_server.id
}

resource "aws_alb_target_group_attachment" "i_0ad44a1272cf12404_80_arn_aws_elasticloadbalancing_ap_northeast_2_850995566165_targetgroup_expected_parts_tg_9817573bf3adeec7" {
  port             = 80
  target_group_arn = aws_alb_target_group.arn_aws_elasticloadbalancing_ap_northeast_2_850995566165_targetgroup_expected_parts_tg_9817573bf3adeec7.arn
  target_id        = aws_instance._fe__expected_parts.id
}

resource "aws_alb_target_group_attachment" "i_0bb54c453d88490e5_80_arn_aws_elasticloadbalancing_ap_northeast_2_850995566165_targetgroup_eficar_admin_tg_7b1f6000ff209c32" {
  port             = 80
  target_group_arn = aws_alb_target_group.arn_aws_elasticloadbalancing_ap_northeast_2_850995566165_targetgroup_eficar_admin_tg_7b1f6000ff209c32.arn
  target_id        = aws_instance._fe__admin_prod.id
}

resource "aws_alb_target_group_attachment" "i_0c8e60a04a154c362_80_arn_aws_elasticloadbalancing_ap_northeast_2_850995566165_targetgroup_efic_connect_tg_c355f96e00a4e956" {
  port             = 80
  target_group_arn = aws_alb_target_group.arn_aws_elasticloadbalancing_ap_northeast_2_850995566165_targetgroup_efic_connect_tg_c355f96e00a4e956.arn
  target_id        = aws_instance._fe__efic_connect.id
}

resource "aws_alb_target_group_attachment" "nWTkl" {
  port             = 3000
  target_group_arn = aws_alb_target_group.arn_aws_elasticloadbalancing_ap_northeast_2_850995566165_targetgroup_k8s_eficar_estimate_942d438e69_2667474494a2ab4d.arn
  target_id        = "198.168.30.186"
}

resource "aws_alb_target_group_attachment" "peyUu" {
  port             = 3000
  target_group_arn = aws_alb_target_group.arn_aws_elasticloadbalancing_ap_northeast_2_850995566165_targetgroup_k8s_eficar_estimate_e20282f359_5027fe405586d308.arn
  target_id        = "198.168.30.52"
}
