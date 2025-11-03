
# Provider Requirements for Module

terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
    null = {
      source  = "hashicorp/null"
      version = "~> 3.0"
    }
  }
}



# Providers - Primary and Secondary Regions

provider "aws" {
  alias   = "use1"
  region  = "us-east-1"
  profile = "devops"
}

provider "aws" {
  alias   = "usw2"
  region  = "us-west-2"
  profile = "devops"
}


# Global Variables

locals {
  app_name    = "my-spring-app"
  app_version = "1.0.0"   # <- change this tag for rollback or upgrade
}


# Primary Region Deployment

module "app_primary" {
  source    = "./modules/ecs_app"
  providers = { aws = aws.use1 }

  region      = "us-east-1"
  app_name    = local.app_name
  app_version = local.app_version
}


# Secondary Region Deployment

module "app_secondary" {
  source    = "./modules/ecs_app"
  providers = { aws = aws.usw2 }

  region      = "us-west-2"
  app_name    = local.app_name
  app_version = local.app_version
}


# Output ALB URLs 

output "primary_alb_url" {
  value = "http://${module.app_primary.alb_dns_name}"
}

output "secondary_alb_url" {
  value = "http://${module.app_secondary.alb_dns_name}"
}

output "primary_app_name" {
  value = module.app_primary.app_name
}

output "secondary_app_name" {
  value = module.app_secondary.app_name
}

