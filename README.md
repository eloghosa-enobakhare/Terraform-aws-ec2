# Terraform AWS EC2 with Remote State

This project provisions an EC2 instance using Terraform with:
- Remote state stored in AWS S3
- State locking using DynamoDB
- Modular structure
- Proper tagging

## What I Learned
- Backend creation order (S3 + DynamoDB first, then terraform init)
- Module boundaries and outputs
- State migration from local to remote

## How to Deploy
1. Create S3 bucket and DynamoDB table
2. Run `terraform init`
3. `terraform plan`
4. `terraform apply`

## Cleanup
`terraform destroy`


