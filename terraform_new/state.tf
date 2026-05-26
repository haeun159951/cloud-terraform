# A state.tf file typically contains a terraform {} configuration block 
# that tells Terraform to store the state file centrally in a secure cloud location instead.
# configuring a remote backend
terraform {
  backend "s3" {
    bucket = "s3-terraform-state-2026-hailey"
    key    = "global/s3/terraform.tfstate"
    region = "us-east-1"
    # This prevents race conditions. If you run a deployment, Terraform "locks" the state so a coworker cannot run a simultaneous deployment and corrupt your infrastructure.
    dynamodb_table = "terraform-lock-file" #Terraform uses the table to lock the statue file during operations
  }
}

#better collaboration, security, state locking, recovery
