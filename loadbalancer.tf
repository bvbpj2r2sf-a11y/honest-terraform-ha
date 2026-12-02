# Application Load Balancer
resource "aws_lb" "honest_lb" {
  name               = "honest-lb"
  internal           = false
  load_balancer_type = "application"
  security_groups    = [aws_security_group.honest_ha_sg.id]
  subnets            = var.subnet_ids

  tags = {
    Name = "honest-lb"
  }
}

# Target Group
resource "aws_lb_target_group" "honest_tg" {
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

# Listener
resource "aws_lb_listener" "http" {
  load_balancer_arn = aws_lb.honest_lb.arn
  port              = 80
  protocol          = "HTTP"

  default_action {
    type             = "forward"
    target_group_arn = aws_lb_target_group.honest_tg.arn
  }
}

#create listener on port 443 with forward action
resource "aws_lb_listener" "honest_alb_listener" {
  default_action {
    type             = "forward"
    target_group_arn = aws_lb_target_group.honest_tg.arn
  }
  load_balancer_arn = aws_lb.honest_lb.arn
  port              = 443
  protocol          = "HTTPS"
#   ssl_policy = "ELBSecurityPolicy-2016-08"
  certificate_arn = aws_acm_certificate.honest_app_acm_cert.arn
}
