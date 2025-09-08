output "public_ip" {
  value = aws_instance.dm_instance.*.public_ip
}

output "private_ip" {
  value = aws_instance.dm_instance.*.private_ip
}

output "az" {
  value = aws_instance.dm_instance.*.availability_zone
}

output "ebs_volumes" {
  value = aws_ebs_volume.data.*.tags.Name
}

output "dns_entries" {
  value = aws_route53_record.record.*.fqdn
}

output "id" {
  value = aws_instance.dm_instance.*.id
}
