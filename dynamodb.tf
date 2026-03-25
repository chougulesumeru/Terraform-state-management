# create a dynamodb table 

resource "aws_dynamodb_table" "terrafomr_locks" {
  name         = "terraform-lock-state"
  billing_mode = "PAY_PER_REQUEST"
  hash_key     = "LockID"

  attribute {
    name = "LockID"
    type = "S" #string
  }

  tags = {
    name        = "terraform-locks"
    Environment = "dev"
  }
}

