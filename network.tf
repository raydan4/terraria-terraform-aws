data "aws_vpc" "default" {
    default = true
}

resource "aws_security_group" "allow_terraria_server" {
  name = "allow-terraria-server"
  description = "Allow inbound terraria server traffic"
  vpc_id = data.aws_vpc.default.id

  ingress {
    description = "Terraria Protocol"
    from_port = var.terraria_config_port
    to_port = var.terraria_config_port
    protocol = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
    ipv6_cidr_blocks = ["::/0"]
  }

  egress {
    from_port = 0
    to_port = 0
    protocol = "-1"
    cidr_blocks = ["0.0.0.0/0"]
    ipv6_cidr_blocks = ["::/0"]
  }

  tags = {
    Name = "Allow Terraria"
  }
}

resource "aws_security_group" "allow_ssh" {
  name = "allow-terraria-ssh"
  description = "Allow inbound terraria server ssh traffic"
  vpc_id = data.aws_vpc.default.id

  ingress {
    description = "SSH"
    from_port = 22
    to_port = 22
    protocol = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
    ipv6_cidr_blocks = ["::/0"]
  }

  egress {
    from_port = 0
    to_port = 0
    protocol = "-1"
    cidr_blocks = ["0.0.0.0/0"]
    ipv6_cidr_blocks = ["::/0"]
  }

  tags = {
    Name = "Allow SSH"
  }
}
