provider "aws" {
  region  = "us-east-2"
}

resource "aws_key_pair" "deployer" {
  key_name   = "my-ssh-key"
  public_key = file("my-ssh-key.pub")
}

resource "aws_security_group" "ssh" {
  name = "allow-ssh"

  ingress {
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }
}

resource "aws_instance" "example" {
  ami           = "ami-0b0b78dcacbab728f"
  instance_type = "t3.micro"
  

  key_name = aws_key_pair.deployer.key_name

  vpc_security_group_ids = [
    aws_security_group.ssh.id
  ]
  tags = {
    Name = "my-instance"
  }
}