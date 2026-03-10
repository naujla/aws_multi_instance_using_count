resource "aws_vpc" "main-vpc" {
  cidr_block = var.vpc 
}

resource "aws_subnet" "subnet" {
  count = length(var.subnet_configs)
  vpc_id = aws_vpc.main-vpc.id
  cidr_block =  var.subnet_configs[count.index].cidr
  tags = {
    Name = var.subnet_configs[count.index].name
    }
}

