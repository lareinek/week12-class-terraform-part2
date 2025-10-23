variable "server_name" {
  description = "lightsail server name"
  type = string
}

variable "availability_zone" {
  description = "availability_zone for server"
  type = string
  default = "us-east-1a"
}

variable "bundle_id" {
  description = "abundle_id for server"
  type = string
  default = "nano_3_0"
}

variable "blueprint_id" {
  description = ""
}

variable "env" {
  description = "tag env for server"
  type = string
  default = "dev"
}

variable "team" {
  description = "tag team for server"
  type = string
  default = "Dev-team"
}
