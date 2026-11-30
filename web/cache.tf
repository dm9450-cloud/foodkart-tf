resource "aws_security_group" "cache" {
  name        = "foodkart-cache-sg"
  description = "Redis cache (made by hand)"
}
