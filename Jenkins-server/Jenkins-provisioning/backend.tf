terraform {
  backend "s3" {
    bucket         = "w7-utc-bucket"
    key            = "Week12-Jenkins/terraform.tfstate"
    region         = "us-east-1"
    dynamodb_table = "jenkins-dynamodb"
    encrypt        = true
  }
}
