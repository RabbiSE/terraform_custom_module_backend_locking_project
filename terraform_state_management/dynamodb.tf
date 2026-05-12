resource "aws_dynamodb_table" "dynamodb_state_table" {
  name           = "${var.env}-dynamodb-state-table"
  billing_mode   = "PAY_PER_REQUEST"
  hash_key       = "LockID"

  attribute {
    name = "LockID"
    type = "S"
  }

  tags = {
    Name        = "${var.env}-dynamodb-state-table"
    Environment = var.env
  }
}