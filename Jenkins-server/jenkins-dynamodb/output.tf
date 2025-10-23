output "dynamodb_table" {
  value = aws_dynamodb_table.tf_locks.name
}