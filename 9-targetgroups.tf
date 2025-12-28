resource "aws_lb_target_group" "App1TargetGroup" {
  name        = "app1-tg-01"
  port        = 80
  protocol    = "HTTP"
  vpc_id      = aws_vpc.sunday-funday-vpc.id
  target_type = "instance"

  health_check {
    enabled             = true
    interval            = 30
    path                = "/"
    protocol            = "HTTP"
    healthy_threshold   = 5
    unhealthy_threshold = 2
    timeout             = 5
    matcher             = "200"
  }

  tags = {
    Name    = "App1-tg-01"
    Service = "App1"
    Owner   = "Chewbacca"
    Project = "Web Service"
  }
}