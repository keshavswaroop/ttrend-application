output "private_ip" {
  value = {
    for name, instance in aws_instance.my_instance :
    name => instance.private_ip
  }
    # value = aws_instance.my_instance.private_ip
}

output "public_ip" {
    value = {
        for name, instance in aws_instance.my_instance :
        name => instance.public_ip
    }
    # value = aws_instance.my_instance.public_ip
}

# output "instance_id" {
#   value = aws_instance.my_instance.id
# }