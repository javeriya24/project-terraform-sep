provider "aws" {
  region = var.region
}

data "aws_security_group" "selected" {
  id = var.security_group
}

resource "aws_ebs_volume" "data" {
  availability_zone = element(element(var.subnets_azs, count.index), 0)
  size              = var.ebs_volume_sz
  type              = var.ebs_volume_type
  count             = var.instance_count

  tags = merge(
    {
      Name = "${var.name}-${count.index}-ebs-data"
    },
    var.tags,
  )
}

data "template_file" "default_injection" {
  count    = var.instance_count
  template = var.user_data
  vars = {
    name     = "${var.name}"
    hostname = "${var.name}-${count.index}.${var.dns_name}"
    counter  = count.index
    tags     = jsonencode(var.tags)
  }
}

resource "aws_instance" "dm_instance" {
  ami                         = var.ami_id
  instance_type               = var.instance_type
  count                       = var.instance_count
  key_name                    = var.key_pair_name
  subnet_id                   = element(element(var.subnets_azs, count.index), 1)
  availability_zone           = element(element(var.subnets_azs, count.index), 0)
  vpc_security_group_ids      = [data.aws_security_group.selected.id]
  associate_public_ip_address = var.public_ip
  iam_instance_profile        = var.iam_instance_profile

  user_data = data.template_file.default_injection[count.index].rendered

  tags = merge(
    {
      Name = "${var.name}-${count.index}"
    },
    var.tags,
  )

  root_block_device {
    volume_size = var.root_volume_sz
  }

  depends_on = [aws_ebs_volume.data]
}

resource "aws_volume_attachment" "ebs_attach" {
  device_name = "/dev/sdb"
  count       = var.instance_count
  volume_id   = aws_ebs_volume.data[count.index].id
  instance_id = aws_instance.dm_instance[count.index].id

  depends_on = [aws_instance.dm_instance]
}

# Create Route53 records
data "aws_route53_zone" "zone" {
  name         = var.dns_zone
  private_zone = true
}

resource "aws_route53_record" "record" {
  zone_id = data.aws_route53_zone.zone.zone_id
  count   = var.instance_count
  name    = "${var.name}-${count.index}.${var.dns_name}"
  type    = "A"
  ttl     = "300"
  records = [aws_instance.dm_instance[count.index].private_ip]
}
