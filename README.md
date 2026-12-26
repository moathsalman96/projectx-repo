# projectx-repo

Terraform for a personal AWS environment: network, Amazon EKS cluster and database, deployed by GitHub Actions.

| Folder | What it creates |
|---|---|
| [`vpc-module/`](vpc-module) | VPC, public and private subnets, routing |
| [`eks-module/`](eks-module) | EKS cluster with self-managed worker nodes, access entries and add-ons |
| [`mongodb-module/`](mongodb-module) | Amazon DocumentDB (MongoDB-compatible), with its password stored in AWS Secrets Manager |
| [`bootstrap/`](bootstrap) | DynamoDB table that locks the Terraform state |
| [`roots/devops-project-main/`](roots/devops-project-main) | Connects the modules for one environment |

## Highlights

- **No stored AWS keys:** GitHub Actions signs in with OIDC.
- **Scoped access:** apps read only their own secrets through IAM roles for service accounts (IRSA).
- **More pods per node:** VPC CNI prefix delegation fixes the default pod limit. See the [EKS module README](eks-module/README.md).

AWS account numbers in this repo are placeholders (`123456789012`). The pipeline reads the real one from the `AWS_ACCOUNT_ID` repository secret.
