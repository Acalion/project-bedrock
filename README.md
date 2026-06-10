# Project Bedrock - AWS Cloud Infrastructure Capstone

## Overview

Project Bedrock is a cloud infrastructure deployment project built on AWS using Terraform, Amazon EKS, S3, Lambda, IAM, and DynamoDB.

The project demonstrates Infrastructure as Code (IaC), container orchestration, networking, security, and serverless computing principles.

---

## Architecture

### Components

- Amazon VPC
- Public Subnets
- Private Subnets
- Internet Gateway
- NAT Gateway
- Amazon EKS Cluster
- EKS Managed Node Group
- Amazon S3 Bucket
- AWS Lambda Function
- Amazon DynamoDB Table
- AWS IAM Users and Roles
- CloudWatch Logging

### High-Level Architecture

Internet
|
VPC
|
+-- Public Subnets
|
+-- Private Subnets
|
+-- Amazon EKS Cluster
|
+-- Worker Nodes
|
+-- DynamoDB
|
+-- S3 Bucket
|
+-- Lambda Function

---

## Infrastructure Provisioning

Infrastructure was provisioned using Terraform.

### Terraform Components

- Backend State Storage (Amazon S3)
- VPC Module
- EKS Module
- IAM Configuration
- DynamoDB Table
- S3 Bucket

---

## Kubernetes Cluster

### Cluster Name

project-bedrock-cluster

### Region

us-east-1

### Worker Nodes

2 EKS Managed Nodes

### Core Services

- CoreDNS
- kube-proxy
- Amazon VPC CNI

---

## Storage

### Amazon S3

Bucket Name:

bedrock-assets-segun

Purpose:

- Asset Storage
- Lambda Trigger Source

---

## Database

### Amazon DynamoDB

Table Name:

retail-products

Primary Key:

id

Billing Mode:

PAY_PER_REQUEST

---

## Serverless Processing

### AWS Lambda

Function Name:

bedrock-asset-processor

Purpose:

Processes files uploaded into the S3 bucket.

---

## Security

### IAM User

bedrock-dev-view

Permissions:

ReadOnlyAccess

---

## Deployment Commands

Initialize Terraform:

```bash
terraform init
```

Validate Configuration:

```bash
terraform validate
```

Preview Infrastructure:

```bash
terraform plan
```

Deploy Infrastructure:

```bash
terraform apply
```

---

## Verification Commands

Check Kubernetes Nodes:

```bash
kubectl get nodes
```

Check System Pods:

```bash
kubectl get pods -n kube-system
```

View Terraform Outputs:

```bash
terraform output
```

---

## Author

Olaniyi Segun

AWS Cloud Infrastructure Capstone Project
