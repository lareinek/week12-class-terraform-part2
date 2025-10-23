#lightsail key 

#resource "aws_lightsail_key_pair" "lightsailkey" {
#  name = var.lightsail_key_pair_name
#}

#create key pairserver

resource "tls_private_key" "key" {
  algorithm = "RSA"
  rsa_bits  = var.rsa_bits
}

resource "aws_key_pair" "key1" {
  key_name   = var.key_name
  public_key = tls_private_key.key.public_key_openssh
}
resource "local_file" "privatekey" {
  filename        = "${var.key_name}.pem"
  file_permission = 0400
  content         = tls_private_key.key.private_key_openssh
}