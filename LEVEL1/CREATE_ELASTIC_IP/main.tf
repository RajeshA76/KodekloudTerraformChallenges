resource "aws_eip" "xfusion-eip" {
  domain = "vpc"  
  tags = {
    "Name": "xfusion-eip"
  }
}

// Verification through AWS CLI
// aws ec2 describe-addresses