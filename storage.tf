# -----------------------------------------------------------------------------
# S3 Bucket — document scans storage
# -----------------------------------------------------------------------------

resource "aws_s3_bucket" "docs" {
  bucket = "${var.project_name}-docs"

  tags = {
    Name        = "${var.project_name}-docs"
    Project     = var.project_name
    Environment = var.environment
    Purpose     = "document-scans"
  }
}
