provider "aws" {
  region = "us-east-2"
}

module "s3" {
  source = "../../s3"
  bucket_name = "qa-lk-bucket"
  region_name = "us-east-2"
}

module "keypair" {
  source = "../../keypair"
  key_name = "qakey"
  rsa_bits_size = 4096
}