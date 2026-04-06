provider "aws" {
  region     = "us-east-1"
  access_key = "AKIAREOTBQDPVAQQXHZB" 
  secret_key = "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"
}

resource "aws_s3_bucket" "app_backup" {
  bucket = "kabari-devops-backup-bucket-2026" 

  tags = {
    Name  = "app-backup-bucket"
    Owner = "Kabari"
  }
}
 
resource "aws_s3_bucket_versioning" "versioning" {
  bucket = aws_s3_bucket.app_backup.id
  versioning_configuration {
    status = "Enabled"
  }
}

output "bucket_name" {
  description = "The name of the S3 bucket created"
  value       = aws_s3_bucket.app_backup.id
}
