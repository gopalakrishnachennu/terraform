provider "aws"   {
    alias = "us-east-1"
    region = "us-east-1"
}

provider "aws"   {
    alias = "us-east-2"
    region = "us-east-2"
}

provider "aws"   {
    alias = "us-east-3"
    region = "us-east-3"
}

resource "aws_instance" "pg_instance" {
    provider = "aws.us-east-1"
    ami = "ami-0ecb62995f68bb549"
    instance_type = "t2.micro"
    subnet_id = "subnet-0510c49a0bdd6d73c"
    key_name = "aws_ec2_login"
    tags = {
        Name = "pg_instance"
    }
}


