resource "aws_iam_user" "admin_ec2_user" {
  name = "Terraform-Admin-EC2-User"

  tags = {
    Name = "Terraform-Admin-EC2-User"
  }
}

resource "aws_iam_user_policy_attachment" "administrator" {
  user       = aws_iam_user.admin_ec2_user.name
  policy_arn = "arn:aws:iam::aws:policy/AdministratorAccess"
}

resource "aws_iam_user_policy_attachment" "ec2_full_access" {
  user       = aws_iam_user.admin_ec2_user.name
  policy_arn = "arn:aws:iam::aws:policy/AmazonEC2FullAccess"
}
