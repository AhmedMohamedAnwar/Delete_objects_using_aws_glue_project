resource "aws_s3_bucket" "glue_scripts" {
  bucket = "delete-script-location-bucket"
}

resource "aws_s3_object" "glue_script" {
  bucket  = aws_s3_bucket.glue_scripts.id 
  key     = "glue_script.py"
  source  = "${path.module}/glue_script.py"
  etag    = filemd5("${path.module}/glue_script.py")
}




resource "aws_glue_job" "Delet_bucket_job" {
  name               = "Delet_bucket_job"
  description        = "Delete large scale S3 buckets"
  role_arn           = aws_iam_role.glue_role.arn
  glue_version       = "5.0"
  max_retries        = 0
  timeout            = 2880
  number_of_workers  = 2
  worker_type        = "G.1X"

  command {
    script_location  = "s3://${aws_s3_bucket.glue_scripts.bucket}/glue_script.py"  # Changed
    name             = "glue-del"
    python_version   = "3"
  }

}