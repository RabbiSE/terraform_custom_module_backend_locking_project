output "dev_public_ip" {
  value = module.dev-infra.public_ip
}

output "dev_public_dns" {
  value = module.dev-infra.public_dns
}

output "dev_private_ip" {
  value = module.dev-infra.private_ip
}

#output "prod_public_ip" {
#  value = module.prod-infra.public_ip
#}
#
#output "prod_public_dns" {
#  value = module.prod-infra.public_dns
#}
#
#output "prod_private_ip" {
#  value = module.prod-infra.private_ip
#}