# ec2 servers 
resource "aws_instance" "server1"{
    instance_type = "t3.micro"
    ami = "ami-0e7595da7787181fd" 
    user_data = file("setup.sh")
    subnet_id = aws_subnet.private1-subnet.id
    vpc_security_group_ids = [aws_security_group.web_sg.id]
    tags ={
        Name ="webserver-1"
        Env = "dev"
    }
} 



resource "aws_instance" "server2"{
    instance_type = "t3.micro"
    ami = "ami-0e7595da7787181fd" 
    user_data = file("setup.sh")
    subnet_id = aws_subnet.private2-subnet.id
    vpc_security_group_ids = [aws_security_group.web_sg.id]
    tags ={
        Name ="webserver-2"
        Env = "dev"
    }
}