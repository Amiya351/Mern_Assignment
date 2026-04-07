data "aws_ami" "ubuntu" {
    most_recent = true
    owners = ["Amiya"]
    filter {
        name = "name"
        values = ["ubuntu/images/hvm-ssd/ubuntu-focal-20.04-amd64-server-*"]
    }
}

# Web Server
resource "aws_instance" "web" {
    ami           = var.ami_id
    instance_type = var.instance_type
    subnet_id     = aws_subnet.public.id
    security_groups = [aws_security_group.web_sg.name]
    key_name      = var.key_name
    tags          = merge(var.tags, { Name = "Web Server" })
}

# DB Server
resource "aws_instance" "db" {
    ami           = var.ami_id
    instance_type = var.instance_type
    subnet_id     = aws_subnet.private.id
    security_groups = [aws_security_group.db_sg.name]
    key_name      = var.key_name
    tags          = merge(var.tags, { Name = "DB Server" })
}