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

Coming soon.
