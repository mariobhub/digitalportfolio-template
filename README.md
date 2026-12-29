# Digital Portfolio Template

An online portfolio hosted on AWS S3 and served by CloudFront. Use it as a
starting point for your own portfolio site.

> **Status:** in progress. Features are being added one at a time.

## Built with

- [Hugo](https://gohugo.io/) : builds the site
- AWS S3 and CloudFront: host and serve it
- Terraform: creates the AWS resources
- GitHub Actions: checks, builds and deploys. A self-hosted runner is optional for private copies.

## Variables

### Terraform

Copy `.env.example` to `.env`, fill in your values, and load it into your
terminal before running Terraform. If you run Terraform in a pipeline, set
the same names as GitHub Actions variables.

| Variable | Purpose | Example |
| --- | --- | --- |
| `TF_VAR_aws_region` | AWS region for the resources | `ap-southeast-2` |
| `TF_VAR_state_bucket_name` | Globally unique name for the Terraform state bucket | `my-state-bucket` |

## Getting started

## First-time setup. (If you prefer the state in S3)

The bucket can't store its own state until it exists, so it is created with
local state first, then the state is moved in.

1. Copy `.env.example` to `.env` in the top folder and fill it in. Load it:

   ```
   # bash
   set -a && source "$(git rev-parse --show-toplevel)/.env" && set +a
   ```

2. Create the bucket with local state:

   ```
   cd infra/terraform/state
   mv backend.tf backend.tf.off
   terraform init
   terraform validate
   terraform plan
   terraform apply
   ```

3. Move the state into the bucket:

   ```
   mv backend.tf.off backend.tf
   terraform init -migrate-state \
     -backend-config="bucket=$TF_VAR_state_bucket_name" \
     -backend-config="region=$TF_VAR_aws_region"
   ```

4. Check that `terraform plan` says `No changes`, then delete the local
   `terraform.tfstate` files.