provider "aws" {
  region = "us-east-1"
}

module "s3" {
  source = "../../s3"
  bucket_name = "dev-lk-bucket"
  region_name = "us-east-1"
}

module "keypair" {
  source = "../../keypair"
  key_name = "devkey"
  rsa_bits_size = 4096
}

module "lightsailserver" {
  source = "../../lightsail"
  server_name = "dev-lightsail-server"
  blueprint_id = "centos_stream_9"
}

module "lightsail_key_pair_name" {
  source = "../../lightsailkey"
  rsa_bits = 4096
  key_name = "dev-lightsail-key"
}