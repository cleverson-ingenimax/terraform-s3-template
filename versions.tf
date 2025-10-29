terraform {
  required_version = ">= 1.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = ">= 5.70"
    }
    # TODO: UNUSED PROVIDER - The random provider is declared but never used in the configuration
    # RECOMMENDATION: Remove this provider declaration to reduce unnecessary dependencies
    random = {
      source  = "hashicorp/random"
      version = ">= 2.0"
    }
  }
}
