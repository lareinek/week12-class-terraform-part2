output "jenkins_public_ip" {
  value       = aws_instance.server.public_ip
  description = "Public IP address of the Jenkins EC2 instance"
}

output "jenkins_public_dns" {
  value       = aws_instance.server.public_dns
  description = "Public DNS of the Jenkins EC2 instance"
}

output "jenkins_url" {
  value       = "http://${aws_instance.server.public_ip}:8080/"
  description = "URL to access the Jenkins server"
}