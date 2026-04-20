#Key Pair for login 


resource "aws_key_pair" "my_key" {
  key_name   = "terra-key-ec2"
  public_key = file("terra-key-ec2.pub")

}
#VPC & Security Group
resource "aws_default_vpc" "default" {
  tags = {
    Name = "Default VPC"
  }
}
#AWS security group
resource aws_security_group my_security_group {
    name = "automate-sg"
    description = "this will add a TF Generated Security Group"
    vpc_id = aws_default_vpc.default.id #interpolation
    #key = aws_key_pair.my_key.key_name
    #inbound rules
    ingress {
        from_port = 22
        to_port = 22
        protocol = "TCP"
        cidr_blocks = ["0.0.0.0/0"]

    }

    ingress {
        from_port = 80
        to_port = 80
        protocol = "tcp"
        cidr_blocks = ["0.0.0.0/0"]
    }
    egress{                #outbound rules
        from_port = 0
        to_port = 0
        protocol = "-1"
        cidr_blocks = ["0.0.0.0/0"]


    }
}

#EC2 instance
resource "aws_instance" "EC2" {
    key_name = aws_key_pair.my_key.key_name
    security_groups = [aws_security_group.my_security_group.my_security_group.name]
    instance_type = "t2.micro"
    ami = "ami-03793655b06c6e29a" #redhat linux


    root_block_device {
        volume_size = 10
        volume_type = "gp3"


      
    }
    tags =  {
        Name = "Automate"
    }
  
}

