resource "aws_dynamodb_table" "terraform_locks" {
  name         = "123456789012-terraform-lock-dev"
  billing_mode = "PAY_PER_REQUEST"
  hash_key     = "LockID"

  attribute {
    name = "LockID"
    type = "S"
  }
}

