module "vpc" {
  source     = "./modules/vpc"
  name       = "${var.name_prefix}-vpc"
  cidr_block = var.vpc_cidr
}

module "public_subnet" {
  source                  = "./modules/subnet"
  name                    = "${var.name_prefix}-public"
  vpc_id                  = module.vpc.vpc_id
  cidr_block              = var.public_subnet_cidr
  availability_zone       = var.availability_zone
  map_public_ip_on_launch = true
}

module "private_subnet" {
  source            = "./modules/subnet"
  name              = "${var.name_prefix}-private"
  vpc_id            = module.vpc.vpc_id
  cidr_block        = var.private_subnet_cidr
  availability_zone = var.availability_zone
}

module "security_group" {
  source        = "./modules/security_group"
  name          = "${var.name_prefix}-sg"
  vpc_id        = module.vpc.vpc_id
  ingress_rules = var.ingress_rules
  egress_rules  = var.egress_rules
}
