
resource "aws_cloudwatch_metric_alarm" "_____________cpu_______" {
  dimensions = {
    InstanceId = "i-05dd3a6b0a7c408b6"
  }

  actions_enabled     = true
  alarm_actions       = ["arn:aws:sns:ap-northeast-2:850995566165:CPU_Watcher"]
  alarm_description   = "## EC2의 CPU 사용률이 80%를 초과함---거래명세서 조회 서비스에서 CPU 사용률이 80%를 초과하고 있습니다.즉시 조치바랍니다."
  alarm_name          = "거래명세서 조회 서비스 CPU 사용량 경고"
  comparison_operator = "GreaterThanOrEqualToThreshold"
  datapoints_to_alarm = 1
  evaluation_periods  = 1
  metric_name         = "CPUUtilization"
  namespace           = "AWS/EC2"
  period              = 1800
  statistic           = "Average"
  threshold           = 80
  treat_missing_data  = "missing"
}

resource "aws_cloudwatch_metric_alarm" "____________cpu_______" {
  dimensions = {
    InstanceId = aws_instance._fe__expected_parts.id
  }

  actions_enabled     = true
  alarm_actions       = ["arn:aws:sns:ap-northeast-2:850995566165:CPU_Watcher"]
  alarm_description   = "## EC2의 CPU 사용률이 80%를 초과함---예상부품 클라이언트에서 CPU 사용률이 80%를 초과하고 있습니다.즉시 조치바랍니다."
  alarm_name          = "예상 부품 클라이언트 CPU 사용량 경고"
  comparison_operator = "GreaterThanOrEqualToThreshold"
  datapoints_to_alarm = 1
  evaluation_periods  = 1
  metric_name         = "CPUUtilization"
  namespace           = "AWS/EC2"
  period              = 1800
  statistic           = "Average"
  threshold           = 80
  treat_missing_data  = "missing"
}

resource "aws_cloudwatch_metric_alarm" "___________cpu_______" {
  dimensions = {
    InstanceId = aws_instance._fe__efichub_client.id
  }

  actions_enabled     = true
  alarm_actions       = ["arn:aws:sns:ap-northeast-2:850995566165:CPU_Watcher"]
  alarm_description   = "## EC2의 CPU 사용률이 80%를 초과함---에픽허브 클라이언트에서 CPU 사용률이 80%를 초과하고 있습니다.즉시 조치바랍니다."
  alarm_name          = "에픽허브 클라이언트 CPU 사용량 경고"
  comparison_operator = "GreaterThanThreshold"
  datapoints_to_alarm = 1
  evaluation_periods  = 1
  metric_name         = "CPUUtilization"
  namespace           = "AWS/EC2"
  period              = 1800
  statistic           = "Average"
  threshold           = 80
  treat_missing_data  = "missing"
}

resource "aws_cloudwatch_metric_alarm" "_________cpu_______" {
  dimensions = {
    InstanceId = aws_instance._fe__eficar_home.id
  }

  actions_enabled     = true
  alarm_actions       = ["arn:aws:sns:ap-northeast-2:850995566165:CPU_Watcher"]
  alarm_description   = "# EC2의 CPU 사용률이 80%를 초과함---에픽카 홈페이지에서 CPU 사용률이 80%를 초과하고 있습니다.즉시 조치바랍니다."
  alarm_name          = "에픽카 홈페이지 CPU 사용량 경고"
  comparison_operator = "GreaterThanOrEqualToThreshold"
  datapoints_to_alarm = 1
  evaluation_periods  = 1
  metric_name         = "CPUUtilization"
  namespace           = "AWS/EC2"
  period              = 300
  statistic           = "Average"
  threshold           = 80
  treat_missing_data  = "missing"
}

resource "aws_cloudwatch_metric_alarm" "______cpu_______" {
  dimensions = {
    InstanceId = aws_instance._fe__efic_connect.id
  }

  actions_enabled     = true
  alarm_actions       = ["arn:aws:sns:ap-northeast-2:850995566165:CPU_Watcher"]
  alarm_description   = "# EC2의 CPU 사용률이 80%를 초과함---에픽커넥트에서 CPU 사용률이 80%를 초과하고 있습니다.즉시 조치바랍니다."
  alarm_name          = "에픽커넥트 CPU 사용량 경고"
  comparison_operator = "GreaterThanOrEqualToThreshold"
  datapoints_to_alarm = 1
  evaluation_periods  = 1
  metric_name         = "CPUUtilization"
  namespace           = "AWS/EC2"
  period              = 300
  statistic           = "Average"
  threshold           = 80
  treat_missing_data  = "missing"
}

resource "aws_cloudwatch_metric_alarm" "admin______cpu_______" {
  dimensions = {
    InstanceId = "i-065ae8da2906a384a"
  }

  actions_enabled     = true
  alarm_actions       = ["arn:aws:sns:ap-northeast-2:850995566165:CPU_Watcher"]
  alarm_description   = "## EC2의 CPU 사용률이 80%를 초과함---Admin 개발모드에서 CPU 사용률이 80%를 초과하고 있습니다.즉시 조치바랍니다."
  alarm_name          = "Admin 개발모드 CPU 사용량 경고"
  comparison_operator = "GreaterThanOrEqualToThreshold"
  datapoints_to_alarm = 1
  evaluation_periods  = 1
  metric_name         = "CPUUtilization"
  namespace           = "AWS/EC2"
  period              = 1800
  statistic           = "Average"
  threshold           = 80
  treat_missing_data  = "missing"
}

resource "aws_cloudwatch_metric_alarm" "aos__________cpu_______" {
  dimensions = {
    InstanceId = aws_instance._fe__aos_parts_mall.id
  }

  actions_enabled     = true
  alarm_actions       = ["arn:aws:sns:ap-northeast-2:850995566165:CPU_Watcher"]
  alarm_description   = "## EC2의 CPU 사용률이 80%를 초과함---AOS 부품 구매 창구에서 악성 프로세스의 발견 등으로 인해 CPU 사용률이 80%를 초과하고 있습니다.즉시 조치바랍니다."
  alarm_name          = "AOS 부품 구매 창구 CPU 사용량 경고"
  comparison_operator = "GreaterThanOrEqualToThreshold"
  datapoints_to_alarm = 1
  evaluation_periods  = 1
  metric_name         = "CPUUtilization"
  namespace           = "AWS/EC2"
  period              = 1800
  statistic           = "Average"
  threshold           = 80
  treat_missing_data  = "missing"
}

resource "aws_cloudwatch_metric_alarm" "niRBn" {
  dimensions = {
    InstanceId = aws_instance._fe__admin_prod.id
  }

  actions_enabled     = true
  alarm_actions       = ["arn:aws:sns:ap-northeast-2:850995566165:CPU_Watcher"]
  alarm_description   = "## EC2의 CPU 사용률이 80%를 초과함---Admin 운영환경에서 CPU 사용률이 80%를 초과하고 있습니다.즉시 조치바랍니다."
  alarm_name          = "Admin 운영환경 CPU 사용량 경고"
  comparison_operator = "GreaterThanOrEqualToThreshold"
  datapoints_to_alarm = 1
  evaluation_periods  = 1
  metric_name         = "CPUUtilization"
  namespace           = "AWS/EC2"
  period              = 300
  statistic           = "Average"
  threshold           = 80
  treat_missing_data  = "missing"
}
