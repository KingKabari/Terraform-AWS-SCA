provider "aws" {
  region     = "us-east-1"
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
