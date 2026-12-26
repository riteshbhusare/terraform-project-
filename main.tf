module "vpc" {
  source = "./modules/vpc"

  aws_project       = var.aws_project
  vpc_cidr          = var.vpc_cidr
  public_subnet     = var.public_subnet
  availability_zone = var.availability_zone
}

module "s3" {
  source = "./modules/s3-bucket"

  aws_project = var.aws_project
  bucket_name = var.bucket_name
}

module "ec2" {
  source = "./modules/ec2-instance"

  aws_project      = var.aws_project
  instance_ami     = var.instance_ami
  instance_type    = var.instance_type
  vpc_id           = module.vpc.vpc_id
  public_subnet_id = module.vpc.public_subnet_id

  depends_on = [module.vpc]
}
