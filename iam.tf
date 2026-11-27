resource "aws_iam_role" "honest_role" {
    name = "honest-role"
    assume_role_policy = <<EOF
    {
    "Version": "2012-10-17",
    "Statement": [
        {
            "Effect": "Allow",
            "Principal": {
                "Service": "ec2.amazonaws.com"
            },
            "Action": "sts:AssumeRole"
        }
    ]
}
EOF
}

resource "aws_iam_role_policy" "honest_s3_policy" {
    name = "honesy-s3-policy"
    role = aws_iam_role.honest_role.id
    policy = <<EOF
    {
    "Version": "2012-10-17",
    "Statement": [
        {
            "Effect": "Allow",
            "Action": [
                "s3:*",
                "s3-object-lambda:*"
            ],
            "Resource": "*"
        }
    ]
}
EOF
}

resource "aws_iam_instance_profile" "honest_instance_profile" {
    name = "honest-instance-profile"
    role = aws_iam_role.honest_role.id
  
}