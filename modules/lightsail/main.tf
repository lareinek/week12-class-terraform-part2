#lightsail instance creation
resource "aws_lightsail_instance" "lightsailserver" {
  name              = var.server_name
  availability_zone = var.availability_zone
  blueprint_id      = var.blueprint_id
  bundle_id         = var.bundle_id
  tags = {
    env  = var.env
    Name = var.team
  }
}
