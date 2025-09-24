resource "aws_eip" "nat_a" {
  domain = "vpc"
  tags = {
    Name = "${local.product}-${var.env}-nat-a"
  }
}

resource "aws_eip" "nat_c" {
  count  = local.isProduction ? 1 : 0
  domain = "vpc"
  tags = {
    Name = "${local.product}-${var.env}-nat-c"
  }
}

resource "aws_eip" "bastion" {
  domain = "vpc"
  tags = {
    Name = "${local.product}-${var.env}-bastion"
  }
}

resource "aws_instance" "bastion" {
  ami                    = "ami-08a59875ad2a26a5f" # Amazon Linux 2023 kernel-6.1 AMI
  instance_type          = "t3.micro"              # vCPU: 2, Memory: 1 GiB
  key_name               = data.aws_key_pair.bastion.key_name
  subnet_id              = aws_subnet.public_a.id
  vpc_security_group_ids = [aws_security_group.bastion.id]
  root_block_device {
    volume_type = "gp3"
    volume_size = 30
  }
  tags = {
    Name = "${local.product}-${var.env}-bastion"
  }
}

resource "aws_eip_association" "bastion" {
  allocation_id = aws_eip.bastion.id
  instance_id   = aws_instance.bastion.id
}
