
#fetch AMI via ssm

data "aws_ssm_parameter" "al2023_ami" {
  name   = "/aws/service/ami-amazon-linux-latest/al2023-ami-kernel-default-x86_64"
}

#ec2 instance

resource "aws_instance" "web" {
  ami                     = data.aws_ssm_parameter.al2023_ami.value
  instance_type           = var.instance_type
  subnet_id               = aws_subnet.public.id
  vpc_security_group_ids  = [aws_security_group.web_sg.id]
  key_name                = var.key_name
  associate_public_ip_address = true

  user_data      = file("${path.module}/user_data.sh")

  tags  = {
    name = "${var.project}-web"
  }
}

