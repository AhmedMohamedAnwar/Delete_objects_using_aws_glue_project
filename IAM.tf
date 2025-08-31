#

data "aws_iam_policy_document" "policy_document" {
  statement {
    sid     = ""
    effect  = "Allow"
    actions = [
      "sts:AssumeRole",
    ]
    principals{
      type = "Service"
      identifiers = ["glue.amazonaws.com"]
    }
  }
}

#

data "aws_iam_policy_document" "role_document" {
  statement {
    sid = ""
    effect = "Allow"
    actions = [
      "s3:GetObject",
      "s3:DeleteObject",
      "s3:PutObject",
    ]

    resources = [
      "arn:aws:s3:::bucket-to-delete-anwar63/*",
      "arn:aws:s3:::awsglue-datasets/"
    ]
  }
}

#

resource "aws_iam_role_policy" "glue_policy" {
  name   = "glue_policy"
  role   = aws_iam_role.test_role.id
  policy = data.aws_iam_policy_document.policy_document.json
}

#

resource "aws_iam_role" "glue_role" {
  name = "glue_role"
  assume_role_policy = data.aws_iam_policy_document.role_document.json

}

#

resource "aws_iam_role_policy_attachment" "test" {
  role = aws_iam_role.glue_role.name
  policy_arn = aws_iam_policy.glue_policy.arn

}