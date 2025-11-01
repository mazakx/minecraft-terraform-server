resource "aws_iam_user" "mc_tf_b3_user" {
  name = "mc_svr_tf_b3"
}

resource "aws_iam_access_key" "mc_tf_b3_user" {
  user = aws_iam_user.mc_tf_b3_user.name
}

output "mc_tf_b3_user_access_key_id" {
  value     = aws_iam_access_key.mc_tf_b3_user.id
  sensitive = true
}

output "mc_tf_b3_user_secret_access_key" {
  value     = aws_iam_access_key.mc_tf_b3_user.secret
  sensitive = true
}

resource "aws_iam_policy" "mc_svr_tf_b3_policy" {
  name        = "minecraft_server_tf_b3_policy"
  description = "Policy for Terraform to manage Minecraft server infrastructure and for boto 3 to manage said infrastructure"
  policy = jsonencode({
    "Version" : "2012-10-17",
    "Statement" : [
      {
        "Sid" : "EC2FullAccessForMinecraftInfra",
        "Effect" : "Allow",
        "Action" : [
          "ec2:RunInstances",
          "ec2:TerminateInstances",
          "ec2:ModifyInstanceAttribute",
          "ec2:StartInstances",
          "ec2:StopInstances",
          "ec2:RebootInstances",
          "ec2:Describe*",
          "ec2:CreateTags",
          "ec2:DeleteTags",
          "ec2:CreateSecurityGroup",
          "ec2:DeleteSecurityGroup",
          "ec2:AuthorizeSecurityGroupIngress",
          "ec2:RevokeSecurityGroupIngress",
          "ec2:AuthorizeSecurityGroupEgress",
          "ec2:RevokeSecurityGroupEgress",
          "ec2:CreateKeyPair",
          "ec2:DeleteKeyPair",
          "ec2:ImportKeyPair",
          "ec2:DescribeKeyPairs",
          "ec2:CreateVolume",
          "ec2:AttachVolume",
          "ec2:DetachVolume",
          "ec2:DeleteVolume",
          "ec2:CreateSnapshot",
          "ec2:DeleteSnapshot",
          "ec2:DescribeSnapshots"
        ],
        "Resource" : "*"
      },
      {
        "Sid" : "NetworkingSupport",
        "Effect" : "Allow",
        "Action" : [
          "ec2:DescribeVpcs",
          "ec2:CreateVpc",
          "ec2:DeleteVpc",
          "ec2:CreateSubnet",
          "ec2:DeleteSubnet",
          "ec2:DescribeSubnets",
          "ec2:CreateInternetGateway",
          "ec2:AttachInternetGateway",
          "ec2:DeleteInternetGateway",
          "ec2:DescribeInternetGateways",
          "ec2:CreateRouteTable",
          "ec2:AssociateRouteTable",
          "ec2:DeleteRouteTable",
          "ec2:CreateRoute",
          "ec2:DeleteRoute",
          "ec2:DescribeRouteTables"
        ],
        "Resource" : "*"
      },
      {
        "Sid" : "IAMPassRoleSupport",
        "Effect" : "Allow",
        "Action" : [
          "iam:PassRole",
          "iam:GetRole",
          "iam:ListRoles"
        ],
        "Resource" : "*"
      },
      {
        "Sid" : "S3OptionalBackupAccess",
        "Effect" : "Allow",
        "Action" : [
          "s3:ListBucket",
          "s3:GetObject",
          "s3:PutObject",
          "s3:DeleteObject"
        ],
        "Resource" : "*"
      },
      {
        "Sid" : "DescribeGlobalResources",
        "Effect" : "Allow",
        "Action" : [
          "ec2:DescribeRegions",
          "ec2:DescribeAvailabilityZones"
        ],
        "Resource" : "*"
      }
    ]
  })
}

resource "aws_iam_user_policy_attachment" "test-attach" {
  user       = aws_iam_user.mc_tf_b3_user.name
  policy_arn = aws_iam_policy.mc_svr_tf_b3_policy.arn
}