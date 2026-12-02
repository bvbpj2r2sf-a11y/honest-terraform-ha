resource "aws_route53_record" "honest_route53_record" {
  zone_id = "Z09418583B9XXKH7RUJDM"
  name    = "honest-app.qscreative.com"
  type    = "A"
  alias {
    name                   = aws_lb.honest_lb.dns_name
    zone_id                = aws_lb.honest_lb.zone_id
    evaluate_target_health = true
  }

}
