variable "aws_region" {
    description = "our main aws region"
    type = string
    default = "us-east-2"  
}
variable "instance_type" {
    description = "our instance type"
    type = string
    default = "t2.micro"
}
variable "ami_id" {
  description = "AMI ID for the EC2 instance"
  type        = string
}

variable "key_name" {
  description = "Name of the SSH key pair"
  type        = string
}

variable "tags" {
  description = "Tags to apply to the instance"
  type        = map(string)
  default     = {
    Name = "Terraform-EC2"
  }
}
