
output "ec2_public_ip" {
  value = module.my_app_server.instance.public_ip
}
