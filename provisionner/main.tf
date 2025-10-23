/*we shoult not be using provisionner. this is for practice purpose
type of provisonner : local-exec, remote-exec, file.
provisionner is like user data its use to execute a commande without connecting to the server
*/

provider "aws" {
  region = "us-east-1"
}

resource "aws_instance" "name" {
    ami = "ami-0e58b56aa4d64231b"
  instance_type = "t2.micro"
  provisioner "file" {  #i put it in the instance bloc if i want it to execute in the instance
    source = "text.txt"
    destination = "/tmp" #where i want to put the file text.txt
  }
}

#commande if i dont want to put in the ec2 bloc
resource "null_resource" "name" {
    provisioner "file" {
      source = "text.txt"
      destination = "/tmp"
    }
    provisioner "remote-exec" {
        inline = [ "sudo yum update -y" ]
    }
    provisioner "local-exec" {
        command = "sleep 4"
    }
}