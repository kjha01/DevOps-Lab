aws_region    = "us-east-2/"
instance_type = "t2.micro"
ami_id        = "ami-0c55b159cbfafe1f0"
key_name      = "my-ssh-key"

tags = {
  Name        = "MyEC2Instance"
  Environment = "Dev"
}
