resource "aws_security_group" "terraform_sg" {

  name = "terraform-security-group"

  description = "Allow SSH"

  ingress {

    description = "SSH"

    from_port = 22

    to_port = 22

    protocol = "tcp"

    cidr_blocks = [
      "0.0.0.0/0"
    ]
  }

  egress {

    from_port = 0

    to_port = 0

    protocol = "-1"

    cidr_blocks = [
      "0.0.0.0/0"
    ]
  }

  tags = {

    Name = "terraform-sg"
  }
}

resource "aws_instance" "terraform_ec2" {

  ami = var.ami_id

  instance_type = var.instance_type

  key_name = var.key_name

  vpc_security_group_ids = [
    aws_security_group.terraform_sg.id
  ]

  tags = {

    Name = var.instance_name
  }
}
