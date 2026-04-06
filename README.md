# AWS EKS Cluster Module

This module provides the foundational EKS control plane resources needed for an Amazon EKS cluster, including the EKS cluster itself, the cluster IAM role, and the required cluster policy attachment.

## What This Module Creates

- 1 EKS cluster
- 1 IAM role for the EKS control plane
- 1 IAM role policy attachment for `AmazonEKSClusterPolicy`

## Usage

```hcl
module "eks_cluster" {
  source = "git::ssh://git@github.com:karoosoftware/terraform-eks-cluster-module.git?ref=<commit-sha>"

  cluster_name            = "eks-margana-preprod"
  cluster_role_name       = "EKSClusterRoleMargana"
  cluster_version         = "1.35"
  endpoint_private_access = true
  endpoint_public_access  = true
  public_access_cidrs     = ["0.0.0.0/0"]
  subnet_ids              = ["subnet-013aa7153bc006bcb", "subnet-042f19f43474846bd"]
}
```

## Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|----------|
| `cluster_name` | Name of the EKS cluster. | `string` | n/a | yes |
| `cluster_role_name` | Name of the IAM role used by the EKS control plane. | `string` | n/a | yes |
| `cluster_version` | Kubernetes version for the EKS cluster. | `string` | n/a | yes |
| `endpoint_private_access` | Whether the EKS cluster API endpoint is reachable from within the VPC. | `bool` | n/a | yes |
| `endpoint_public_access` | Whether the EKS cluster API endpoint is reachable from the public internet. | `bool` | n/a | yes |
| `public_access_cidrs` | CIDR blocks allowed to reach the public EKS cluster API endpoint. | `list(string)` | n/a | yes |
| `subnet_ids` | Subnet IDs used by the EKS cluster control plane. | `list(string)` | n/a | yes |

## Outputs

| Name | Description |
|------|-------------|
| `cluster_id` | EKS cluster name |
| `cluster_arn` | ARN of the EKS cluster |
| `cluster_name` | Name of the EKS cluster |
| `cluster_endpoint` | API server endpoint for the EKS cluster |
| `cluster_version` | Kubernetes version of the EKS cluster |
| `cluster_security_group_id` | Security group ID associated with the EKS cluster |
| `cluster_role_arn` | IAM role ARN used by the EKS control plane |

## Notes

- This module manages the EKS control plane only.
- This module expects existing subnets to be passed in by the caller.
- This module creates and manages the EKS cluster IAM role and attaches `AmazonEKSClusterPolicy`.
- This module does not manage VPCs, subnets, route tables, or other shared networking resources.
- This module does not manage worker compute such as managed node groups or Fargate profiles.
- The cluster security group is created by EKS and exposed as an output for consumers that need it.

## Release Process

- Update the root `VERSION` file in the same change that should be released, using semantic versioning such as `1.0.1`, `1.1.0`, or `2.0.0`.
- Push the change to `develop` and let the `terraform-validate` workflow pass.
- Open a pull request from `develop` to `main` and let the `terraform-validate` workflow pass again.
- Merge the pull request to `main`.
- Pushing to `main` triggers the automated release workflow, which:
  - reads `VERSION`,
  - checks that tag `v<VERSION>` does not already exist,
  - creates and pushes the tag,
  - creates the GitHub release automatically.
- If `VERSION` has not been updated and the tag already exists, validation and release will fail.
- Consume released versions from other Terraform repos by pinning the module source with the released tag, for example:

```bash
source = "git::ssh://git@github.com:karoosoftware/terraform-eks-cluster-module.git?ref=v1.0.0"
```

## Prerequisites

- Terraform 1.5+
- AWS provider configured in the root module
- IAM permissions to create EKS clusters, IAM roles, and IAM policy attachments
- Existing subnets suitable for EKS cluster placement
