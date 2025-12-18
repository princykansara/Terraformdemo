resource "aws_instance" "web" {
  
  ami = "ami-00ca570c1b6d79f36"
  instance_type = "t3.micro"
  count = 2
  subnet_id = aws_subnet.DemoSubnets.id
  vpc_security_group_ids = [ aws_security_group.Demo_Securitygroup.id ]



  tags = {
    Name = "Hey devops" 
  }
}

// create the VPC
resource "aws_vpc" "DemoVPC" {
  cidr_block = "10.10.0.0/16"
}

// Create the Subnets
resource "aws_subnet" "DemoSubnets" {
  vpc_id     = aws_vpc.DemoVPC.id
  cidr_block = "10.10.1.0/24"

  tags = {
    Name = "DemoSubnets"
  }
}

// Create internet Gateway 
resource "aws_internet_gateway" "Demo_Gateway" {
  vpc_id = aws_vpc.DemoVPC.id

  tags = {
    Name = "Demo_Gateway"
  }
}

// create the Route table 
resource "aws_route_table" "Demo_Route" {
  vpc_id = aws_vpc.DemoVPC.id

  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.Demo_Gateway.id
  }
  tags = {
    Name = "Demo_Route"
  }
}

// Subnet accociated with route table 
resource "aws_route_table_association" "Demo_Routetable_accsociated" {
  subnet_id      = aws_subnet.DemoSubnets.id
  route_table_id = aws_route_table.Demo_Route.id
}


// Security Group 

resource "aws_security_group" "Demo_Securitygroup" {
  name        = "Demo_Securitygroup"
  vpc_id      = aws_vpc.DemoVPC.id

  tags = {
    Name = "Demo_Securitygroup"
  }
  egress {
    from_port        = 22
    to_port          = 22
    protocol         = "-1"
    cidr_blocks      = ["0.0.0.0/0"]
    ipv6_cidr_blocks = ["::/0"]
  }
  egress {
    from_port        = 0
    to_port          = 0
    protocol         = "-1"
    cidr_blocks      = ["0.0.0.0/0"]
    ipv6_cidr_blocks = ["::/0"]
  }
  
}


