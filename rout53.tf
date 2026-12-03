resource "aws_route53_record" "saturday_route53_record" {
  zone_id = "Z09418583B9XXKH7RUJDM"
  name    = "saturday-app.qscreative.com"
  type    = "A"
  alias {
    name                   = aws_lb.saturday_lb.dns_name
    zone_id                = aws_lb.saturday_lb.zone_id
    evaluate_target_health = true
  }

}
