module "dev-infra" {
    source = "./infra"
    ami = "ami-05d62b9bc5a6ca605"
    volume_size = 10
    env = "dev"
    instance_count = 1
    instance_type = "t3.micro"
    hash_key = "StudentID"
}

#module "prod-infra" {
#    source = "./infra"
#    ami = "ami-05d62b9bc5a6ca605"
#    volume_size = 10
#    env = "prod"
#    instance_count = 2
#    instance_type = "t3.micro"
#    hash_key = "StudentID"
#}