terraform {
    required_providers {
        aws = {
            source  = "hashicorp/aws" # Specifying the source of the provider
            version = "~> 6.0"        # Patches will be automatically applied within the same major version only; can't go from 6.x to 7.x
        }
    }
    required_version = ">= 1.0" # Terraform version 
}

provider "aws" {
    #version = "~> 6.0" #Patches will be automatically applied within the same major version only can't go from 6.x to 7.x
    region = "ap-south-1"
}