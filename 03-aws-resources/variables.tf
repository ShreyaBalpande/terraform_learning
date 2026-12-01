variable "ec2_instance_type" {
    default = "t2.micro"
    type = string
  
}

variable "ec2_root_storage_type" {
    default = 8
    type = number
  
}

variable "ec2_ami_id" {
    default = "ami-02fffd5f990bcc920"
    type = string
  
}

variable "aws_region" {
    default = "us-east-1"
    type = string
  
}