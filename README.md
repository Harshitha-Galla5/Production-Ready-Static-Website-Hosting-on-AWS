# Production-Ready AWS Static Website Infrastructure using Terraform

![Terraform](https://img.shields.io/badge/Terraform-IaC-623CE4?logo=terraform)
![AWS](https://img.shields.io/badge/AWS-Cloud-orange?logo=amazonaws)
![CloudFront](https://img.shields.io/badge/CloudFront-CDN-blue)
![S3](https://img.shields.io/badge/Amazon-S3-green)
![License](https://img.shields.io/badge/License-MIT-blue)

> **Production-inspired Infrastructure as Code (IaC) project
> demonstrating secure static website hosting on AWS using reusable
> Terraform modules, remote state management, and enterprise best
> practices.**

------------------------------------------------------------------------

# Project Overview

This project provisions a secure, scalable, and production-inspired
static website hosting platform on AWS entirely through **Terraform**.
Instead of manually creating cloud resources, every infrastructure
component is declared as code, making deployments reproducible, version
controlled, and easy to maintain.

The architecture follows Infrastructure as Code (IaC) principles by
separating reusable modules from environment-specific configurations.
This approach minimizes duplication, improves maintainability, and
enables teams to deploy identical infrastructure across multiple
environments with confidence.

Terraform was selected because it provides a declarative language, state
management, modular architecture, and excellent AWS integration.
Reusable modules make the infrastructure easier to extend while ensuring
consistency across development and production.

AWS services were selected to provide a secure and globally distributed
hosting platform. Amazon S3 stores the static website privately, Amazon
CloudFront delivers content with low latency, Origin Access Control
ensures only CloudFront can access the bucket, and AWS WAF protects the
application against common web threats.

The project also demonstrates production practices such as remote
Terraform state storage, DynamoDB state locking, server-side encryption,
object versioning, lifecycle management, and modular infrastructure
design.

------------------------------------------------------------------------

# Architecture Diagram


![Architecture](screenshots/project-architecture.png)

CloudFront acts as the global entry point for user requests while AWS
WAF filters malicious traffic. Origin Access Control securely connects
CloudFront with a private S3 bucket, preventing direct public access.
Terraform stores its state remotely in Amazon S3 while DynamoDB prevents
concurrent state modifications.

------------------------------------------------------------------------

# Request Flow

1.  **User** sends a request.
2.  **AWS WAF** inspects and filters malicious requests.
3.  **CloudFront** serves cached content from the nearest edge location
    whenever possible.
4.  **Origin Access Control (OAC)** authenticates CloudFront before
    accessing the origin.
5.  **Private Amazon S3 Bucket** serves website assets only to
    CloudFront.

------------------------------------------------------------------------

## Infrastructure Components

| Component | Purpose |
|-----------|---------|
| **Amazon S3** | Stores static website assets in a **private S3 bucket** with Block Public Access enabled. It acts as the secure origin for CloudFront. |
| **Amazon CloudFront** | Delivers website content through AWS's global Content Delivery Network (CDN), reducing latency, improving performance, and caching static assets at edge locations. |
| **AWS WAF** | Protects the application from common web attacks such as SQL Injection (SQLi), Cross-Site Scripting (XSS), bots, and malicious requests before they reach CloudFront. |
| **IAM** | Implements the principle of least privilege by providing secure permissions for Terraform to provision and manage AWS resources. |
| **Amazon DynamoDB** | Stores Terraform state locks, ensuring only one Terraform operation can modify the infrastructure at a time and preventing state corruption. |
| **Terraform Remote Backend** | Stores the Terraform state file in an Amazon S3 bucket, enabling centralized state management, collaboration, and version control for infrastructure deployments. |
| **Origin Access Control (OAC)** | Securely connects CloudFront to the private S3 bucket, preventing direct public access and ensuring all content is served only through CloudFront. |
| **S3 Versioning** | Preserves previous versions of objects, allowing recovery from accidental deletion or unintended modifications. |
| **Server-side Encryption (SSE)** | Automatically encrypts all objects stored in Amazon S3, protecting data at rest using AWS-managed encryption keys. |
| **Lifecycle Rules** | Automatically manages object storage by transitioning or deleting old objects, helping reduce storage costs and improve lifecycle management. |

------------------------------------------------------------------------

# Features

-   Modular Terraform architecture
-   Development and Production environments
-   Remote Terraform backend
-   Private S3 website hosting
-   CloudFront CDN
-   Origin Access Control
-   AWS WAF integration
-   State locking using DynamoDB
-   Versioning enabled
-   Server-side encryption
-   Lifecycle rules
-   Reusable modules
-   Infrastructure as Code
-   Scalable architecture

------------------------------------------------------------------------

# Security Features

-   Private S3 bucket (no public access)
-   CloudFront Origin Access Control
-   AWS WAF filtering
-   IAM least privilege
-   Encrypted S3 objects
-   Versioned storage
-   Remote state protection
-   DynamoDB state locking
-   Modular infrastructure reducing configuration drift

------------------------------------------------------------------------

# Repository Structure

``` text
aws-static-website-terraform/
├── backend/
├── environments/
│   ├── dev/
│   └── prod/
├── modules/
│   ├── acm/
│   ├── cloudfront/
│   ├── monitoring/
│   ├── route53/
│   ├── s3/
│   └── waf/
├── website/
└── README.md
```

-   **backend/** -- Remote backend configuration.
-   **environments/** -- Environment-specific variables and deployments.
-   **modules/** -- Reusable Terraform modules.
-   **website/** -- Static website source files.

------------------------------------------------------------------------

# Terraform Modules

-   **S3 Module** -- Creates secure storage buckets.
-   **CloudFront Module** -- Configures CDN distribution.
-   **WAF Module** -- Deploys web ACL rules.
-   **Monitoring Module** -- Placeholder for CloudWatch resources.
-   **ACM Module** -- SSL certificate provisioning.
-   **Route53 Module** -- DNS management.

------------------------------------------------------------------------

# Environment Structure

Separate **dev** and **prod** environments allow testing changes safely
before production deployment. Both reuse the same Terraform modules
while providing different variables and configurations, ensuring
consistency and reducing maintenance effort.

------------------------------------------------------------------------

# Remote Backend

Terraform state is stored remotely in Amazon S3 to enable collaboration
across teams. DynamoDB provides state locking so only one Terraform
operation can modify the infrastructure at a time, preventing state
corruption and deployment conflicts.

------------------------------------------------------------------------

# Deployment Guide

## 1. Clone the Repository

```bash
git clone https://github.com/Harshitha-Galla5/aws-static-website-terraform.git
cd aws-static-website-terraform
```

---

## 2. Deploy the AWS Infrastructure

Navigate to the desired environment.

```bash
cd environments/dev
```

Initialize Terraform.

```bash
terraform init
```

Review the execution plan.

```bash
terraform plan
```

Provision the infrastructure.

```bash
terraform apply
```

---

## 3. Build the React Application

Navigate to the website directory.

```bash
cd ../../website
```

Install dependencies.

```bash
npm install
```

Generate the production build.

```bash
npm run build
```

---

## 4. Upload Website Files to Amazon S3

Replace the bucket name if you are using a different environment.

```bash
aws s3 sync dist/ s3://<your-s3-bucket-name> --delete
```

The `--delete` option ensures that files removed from the local build are also removed from the S3 bucket, keeping the deployment in sync.

---

## 5. Invalidate the CloudFront Cache

After uploading new files, invalidate the CloudFront cache so users receive the latest version instead of cached content.

```bash
aws cloudfront create-invalidation \
  --distribution-id <your-cloudfront-distribution-id> \
  --paths "/*"
```

For **PowerShell**, use:

```powershell
aws cloudfront create-invalidation `
  --distribution-id E3V5JS98DV2SEA `
  --paths "/*"
```

Wait until the invalidation completes, then open the CloudFront URL.

---

## 6. Access the Website

Once the deployment is complete, open the **CloudFront Distribution Domain Name** in your web browser.

Example:

```text
https://d123456abcdef8.cloudfront.net
```

Your static website is now securely accessible worldwide through **Amazon CloudFront**. CloudFront caches content at edge locations, providing low-latency access while securely retrieving objects from the private Amazon S3 bucket using **Origin Access Control (OAC)**.

------------------------------------------------------------------------

# Cost Optimization

-   CloudFront reduces origin requests.
-   Lifecycle policies remove unnecessary storage.
-   Static hosting avoids compute costs.
-   Reusable modules reduce operational overhead.
-   Private S3 minimizes unnecessary exposure.

------------------------------------------------------------------------

# Screenshots

## CloudFront

![CloudFront](screenshots/cloudfront.png)

## Amazon S3

![S3](screenshots/s3-bucket.png)

## AWS WAF

![WAF](screenshots/waf.png)

## Terraform Apply

![Terraform](screenshots/terraform-apply.png)

## Live Website

![Website](screenshots/live-website.png)

------------------------------------------------------------------------

## Challenges Faced

| Challenge | Solution |
|-----------|----------|
| **CloudFront Caching** | After updating the website, the latest changes were not immediately visible because CloudFront served cached content. This was resolved by creating a **CloudFront cache invalidation** to refresh the cached objects. |
| **Origin Access Control (OAC) Permissions** | Initially, CloudFront was unable to access the private S3 bucket. The issue was resolved by configuring the correct **S3 bucket policy** to allow access only through the CloudFront distribution using Origin Access Control (OAC). |
| **AWS WAF Deployment** | Since CloudFront is a global service, the associated AWS WAF Web ACL had to be created in the **US East (N. Virginia) (`us-east-1`)** region. Deploying it in the correct region resolved the integration issue. |
| **Remote Backend Migration** | Migrating from a local Terraform state to a remote backend required careful configuration of the S3 backend and DynamoDB state locking. The migration was completed safely using Terraform's backend initialization process. |
| **S3 Bucket Policy Configuration** | Ensuring the S3 bucket remained private while allowing CloudFront access required a properly configured bucket policy. The final policy granted read access exclusively to the CloudFront distribution through Origin Access Control. |


------------------------------------------------------------------------

# Learning Outcomes

-   Infrastructure as Code
-   Terraform modules
-   Remote state management
-   State locking
-   CloudFront CDN
-   AWS WAF
-   Origin Access Control
-   S3 security
-   IAM best practices
-   Environment separation
-   Versioning
-   Encryption
-   Lifecycle management
-   Production-style infrastructure
-   Reusable architecture

------------------------------------------------------------------------

# Future Improvements

-   GitHub Actions CI/CD
-   Route53 integration
-   ACM automation
-   CloudWatch dashboards
-   Infrastructure monitoring
-   Multi-region deployment
-   Automated Terraform testing
-   Cost reporting
-   Security scanning

------------------------------------------------------------------------

# Author

**Harshitha Galla**

Aspiring DevOps & Cloud Engineer passionate about Infrastructure as
Code, AWS, Terraform, Kubernetes, and production-grade cloud
architectures.

------------------------------------------------------------------------

# License

This project is licensed under the **MIT License**.
