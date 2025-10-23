variable "region_name" {
  description = "region where you want to creare the bucket"
  type = string
  default = "us-east-2"
}

variable "bucket_name" {
  description = "bucket name"
  default = "dev-lk_bucket"
  type = string
}