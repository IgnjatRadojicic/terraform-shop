module "network" {
  source = "../../modules/network"

  name = local.name
  cidr = "10.1.0.0/16"

  zones = {
    us-east-1a = 1
    us-east-1b = 2
  }
}

module "orders" {
  source = "../../modules/orders"

  name       = local.name
  vpc_id     = module.network.vpc_id
  subnet_ids = module.network.private_subnet_ids
  memory     = 256
  log_days   = 90
}

locals {
  name = "shop-prod"
}

output "queue_url" {
  value = module.orders.queue_url
}

output "receipts_bucket" {
  value = module.orders.receipts_bucket
}
