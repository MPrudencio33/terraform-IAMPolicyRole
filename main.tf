resource "aws_dynamodb_table" "marlon-bookinventory" {
  name           = "marlon-bookinventory"
  billing_mode   = "PAY_PER_REQUEST"
  hash_key       = "ISBN"
  range_key      = "Genre"
  table_class    = "STANDARD"

  attribute {
    name = "ISBN"
    type = "S"
  }

  attribute {
    name = "Genre"
    type = "S"
  }

  attribute {
    name = "Title"
    type = "S"
  }

  attribute {
    name = "Author"
    type = "S"
  }
  
  attribute {
    name = "Stock"
    type = "N"
  }
  
  # Define Global Secondary Index (GSI)
  global_secondary_index {
    name               = "TitleIndex"
    hash_key           = "Title"
    projection_type    = "ALL"  # This includes all attributes in the index
  }

  global_secondary_index {
    name               = "AuthorIndex"
    hash_key           = "Author"
    projection_type    = "ALL"  # This includes all attributes in the index
  }
  global_secondary_index {
    name               = "StockIndex"
    hash_key           = "Stock"
    projection_type    = "ALL"  # This includes all attributes in the index
  }
  
  tags = {
        Name        = "marlon-bookinventory"
        Environment = "dev"
    }
}

resource "aws_iam_policy" "marlon-new-dynamodb-read" {
  name        = "marlon-new-dynamodb-read"
  description = "Policy to allow read access to DynamoDB table"

  # Terraform's "jsonencode" function converts a
  # Terraform expression result to valid JSON syntax.
  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
      Effect = "Allow"
      Action = [
          "dynamodb:GetItem",
          "dynamodb:BatchGetItem",
          "dynamodb:Query",
          "dynamodb:Scan",
          "dynamodb:DescribeTable",
          "dynamodb:ListTables",
          "dynamodb:ListTagsOfResource",
          "dynamodb:DescribeReservedCapacity",
          "dynamodb:DescribeLimits",
          "dynamodb:DescribeTimeToLive"
        ]
        Resource = "arn:aws:dynamodb:us-east-1:255945442255:table/marlon-bookinventory"
      },
    ]
  })
}

resource "aws_iam_role" "marlon-dynamodb-read-role" {
  name = "marlon-dynamodb-read-role"

  # Terraform's "jsonencode" function converts a
  # Terraform expression result to valid JSON syntax.
  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Action = "sts:AssumeRole"
        Effect = "Allow"
        Principal = {
          Service = "ec2.amazonaws.com"
        }
      },
    ]
  })

  tags = {
    tag-key = "tag-value"
  }
}

resource "aws_iam_instance_profile" "instance_profile" {
  name = "instance-profile"
  role = aws_iam_role.marlon-dynamodb-read-role.name
}
 

resource "aws_instance" "marlon-ec2" {
    ami            = "ami-00ca32bbc84273381" # Amazon Linux 2023
    instance_type  = "t3.micro"
    subnet_id     = "subnet-03756451ef526c87c"
    associate_public_ip_address = true 
    vpc_security_group_ids = [aws_security_group.allow_ssh.id]

    iam_instance_profile = aws_iam_instance_profile.instance_profile.name
       
    tags = {
        Name = "marlon-ec2"
    }
  }

  resource "aws_security_group" "allow_ssh" { 
  name        = "marlon-security-group"  
  description = "Allow SSH inbound" 
  vpc_id      = "vpc-02381281dc299d125"  
  
  # Inbound rules
  ingress {
    description = "SSH from anywhere"
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }
}

