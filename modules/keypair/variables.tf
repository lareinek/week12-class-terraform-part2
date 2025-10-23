variable "key_name" {
  description = "keypair name"
  type = string
}

variable "rsa_bits_size" {
  description = "key size"
  default = 2048
  type = string
}
