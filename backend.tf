terraform {
  backend "s3" {
        bucket = "terraform-state-bucket-ptesk-infra-static-website"
        key    = "dev/terraform.tfstate" # Path inside the S3 bucket where the state file will be stored
        region = "ap-south-1"
        encrypt = true
        use_lockfile = true # Enables state locking to prevent concurrent operations
    }
}