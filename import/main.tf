provider "aws" {
  region = "us-east-1"
}

import {
  to = aws_instance.example
   identity = {
    id = "i-0a444be928516f5de"
  }
}
