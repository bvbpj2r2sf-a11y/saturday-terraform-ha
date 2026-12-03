resource "aws_lb" "saturday_lb" {
  name               = "saturday-lb"
  internal           = false
  load_balancer_type = "application"
  security_groups    = [aws_security_group.saturday_ha_sg.id]
  subnets            = var.subnet_ids
  enable_deletion_protection = false
}

resource "aws_lb_target_group" "saturday_tg" {
  name     = "honest-tg"
  port     = 80
  protocol = "HTTP"
  vpc_id   = var.vpc_id

  health_check {
    path = "/"
    healthy_threshold = 5
    unhealthy_threshold = 2
    timeout = 5
    interval = 30
    port = 80
  }
}

resource "aws_lb_listener" "saturday_lb" {
  load_balancer_arn = aws_lb.saturday_lb.arn
  port              = 80
  protocol          = "HTTP"

  default_action {
    type             = "forward"
    target_group_arn = aws_lb_target_group.saturday_tg.arn
  }
}

#create listener on port 443 with forward action
resource "aws_lb_listener" "saturday_alb_listener" {
  default_action {
    type             = "forward"
    target_group_arn = aws_lb_target_group.saturday_tg.arn
  }
  load_balancer_arn = aws_lb.saturday_lb.arn
  port              = 443
  protocol          = "HTTPS"
  ssl_policy = "ELBSecurityPolicy-2016-08"
  certificate_arn = aws_acm_certificate.saturday_app_acm_cert.arn
}

