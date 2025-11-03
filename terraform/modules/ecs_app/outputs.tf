output "app_name" {
  value = var.app_name
}

output "alb_dns_name" {
  value = aws_lb.app_alb.dns_name
}
