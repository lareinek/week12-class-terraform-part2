provider "aws" {
  region = "us-east-1"
}

module "s3" {
  source = "../../s3"
  bucket_name = "prod-lk-bucket"
  region_name = "us-east-1"
}

module "keypair" {
  source = "../../keypair"
  key_name = "prodkey"
  rsa_bits_size = 4096
}