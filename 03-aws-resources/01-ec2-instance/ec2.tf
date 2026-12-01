# you need key pair , vpc and security group

resource aws_key_pair my_key {
    key_name = "terra-key-ec2"
    public_key = file("terraform-key.pub")
}

resource aws_default_vpc default {

}

resource aws_security_group my_security_gp {
    name = "automate-sg"
    description = "this will add a TF generated security group"
    vpc_id = aws_default_vpc.default.id  # interpolation = is a way values inhert or extracts from a terraform block
    
    # inbound rules
    ingress {
        from_port = 22
        to_port = 22
        protocol = "tcp"
        cidr_blocks = ["0.0.0.0/0"]
    }
    
    ingress {
        from_port = 80
        to_port = 80
        protocol = "tcp"
        cidr_blocks = ["0.0.0.0/0"]

    }

    egress  {
        from_port = 0
        to_port = 0
        protocol = "-1" # port range all (all access)
        cidr_blocks = ["0.0.0.0/0"]
    }

    tags = {
      name = "automate_sg"
    }

}  

resource "aws_instance" "my_instance" {
    key_name = aws_key_pair.my_key.key_name
    security_groups = [aws_security_group.my_security_gp.name]
    instance_type = var.ec2_instance_type
    ami = var.ec2_ami_id
    
    root_block_device {
      volume_size = 8
      volume_type = "gp3"
    }
  
     tags = {
       Name = "tf-server"
     }
}

