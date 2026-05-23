# For this task, create an EC2 instance using Terraform with the following requirements:

# The EC2 instance must use the value datacenter-ec2 as its Name tag, which defines the instance name in AWS.

# Use the Amazon Linux ami-0c101f26f147fa7fd to launch this instance.

# The Instance type must be t2.micro.

# Create a new RSA key named datacenter-kp.

# Attach the default (available by default) security group. By default it will create that

resource "tls_private_key" "generated" {
  algorithm = "RSA"
  rsa_bits  = 4096
}

resource "aws_key_pair" "datacenter-kp" {
  key_name   = "datacenter-kp"
  public_key = tls_private_key.generated.public_key_openssh
}


resource "aws_instance" "datacenter-ec2" {
    ami = "ami-0c101f26f147fa7fd"
    instance_type = "t2.micro"
    key_name = aws_key_pair.datacenter-kp.key_name


    tags = {
        Name = "datacenter-ec2"
    }

}