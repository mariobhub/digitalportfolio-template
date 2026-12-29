# Digital Portfolio Template

An online portfolio hosted on AWS S3 and served by CloudFront. Use it as a
starting point for your own portfolio site.

> **Status:** in progress. Features are being added one at a time.

## Built with

- [Hugo](https://gohugo.io/): builds the site
- AWS S3 and CloudFront: host and serve it
- Terraform: creates the AWS resources
- GitHub Actions: checks, builds and deploys. Uses GitHub-hosted runners by
  default; a self-hosted runner is optional for private copies.

## Variables

Placeholders for now. Never commit real values.

| Variable | Purpose | Example |
| --- | --- | --- |
| `AWS_REGION` | AWS region for the site bucket | `ap-southeast-2` |
| `DOMAIN_NAME` | Address of the site | `portfolio.example.com` |
| `RUNNER_LABEL` | Runner that GitHub Actions uses | `ubuntu-latest` |

## Getting started

Coming soon.
