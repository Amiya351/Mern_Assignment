# Web SG
resource "aws_security_group" "web_sg" {
    name        = "web-sg"
    description = "Allow HTTP and SSH traffic"
    vpc_id      = aws_vpc.main.id

    ingress {
        from_port   = 22
        to_port     = 22
        protocol    = "tcp"
        cidr_blocks = ["var.my_ip"]
    }
    tags = merge(var.tags, { Name = "Web Security Group" })

    ingress {
        from_port   = 3000
        to_port     = 3000
        protocol    = "tcp"
        cidr_blocks = ["var.my_ip"]
    }

    egress {
        from_port   = 0
        to_port     = 0
        protocol    = "-1"
        cidr_blocks = ["0.0.0.0/0"]
    }
}

# DB SG
resource "aws_security_group" "db_sg" {
    name        = "db-sg"
    description = "Allow MongoDB traffic from web-sg"
    vpc_id      = aws_vpc.main.id

    ingress {
        from_port   = 27017
        to_port     = 27017
        protocol    = "tcp"
        security_groups = [aws_security_group.web_sg.id]
    }
    tags = merge(var.tags, { Name = "DB Security Group" })
}

