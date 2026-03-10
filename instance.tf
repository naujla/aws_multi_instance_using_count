resource "aws_instance" "aws-linux" {  
  #for_each = local.server_map
  count = var.num-instance[0]
  ami = var.instance_configs[0].ami
  instance_type = var.instance_configs[0].instance_type
  subnet_id = element(aws_subnet.subnet[*].id, count.index % 2)
  tags = {
    Name = "${var.instance_configs[0].hostname}-${count.index % 2 + 1}"
  }
}

resource "aws_instance" "ubuntu" {  
  count = var.num-instance[1]
  ami = var.instance_configs[1].ami
  instance_type = var.instance_configs[1].instance_type
  subnet_id = element(aws_subnet.subnet[*].id, count.index % 2)
  tags = {
    Name = "${var.instance_configs[1].hostname}-${count.index % 2 + 1}"
  }
}

