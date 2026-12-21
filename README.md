
# AWS Infrastructure with Terraform

This project uses Terraform to provision a small AWS environment in the
`eu-central-1` region. It demonstrates basic network setup, an EC2 instance,
S3 object storage, and an IAM role that allows the instance to read a web page
from S3.

## What it creates

- A VPC with a public subnet and a private subnet.
- An internet gateway and a route table that provides internet routing for the
  public subnet.
- A `t3.micro` EC2 instance in the public subnet. Its user data installs Apache
  and copies `index.html` from S3 to Apache's document root.
- An S3 bucket containing the project's `index.html` file.
- An EC2 IAM role and instance profile with S3 access.
- A security group with an inbound HTTP rule on port 80.

## Requirements

- Terraform with support for AWS provider version 6.x.
- An AWS account and credentials configured for the Terraform AWS provider.
- Permissions to create the VPC, EC2, IAM, and S3 resources in the account.

The S3 bucket name in `s3_bucket.tf` must be globally unique. Change it there
and in the S3 resource ARN in `iam_s3_access.tf` if it is already in use.

## Deploy

Run these commands from the project directory:

```sh
terraform init
terraform validate
terraform plan
terraform apply
```

Review the plan before applying. Creating AWS resources may incur charges.

## Important configuration note

The HTTP security group is currently defined separately and is not associated
with the EC2 instance. As a result, the instance may not be reachable over HTTP
as configured. Associate the security group with the instance and verify the
resulting network rules before expecting the web page to be publicly
accessible.

## Clean up

When you no longer need the resources, remove them with:

```sh
terraform destroy
```

Review the proposed deletions before confirming.

## Project files

- `provider.tf` — AWS provider configuration and region.
- `vpc.tf`, `public_subnet.tf`, `private_subnet.tf`,
  `internet_gateway.tf`, and `route_table.tf` — network resources.
- `ec2_instance.tf` and `security_group_http.tf` — EC2 and HTTP security group.
- `iam_s3_access.tf` — IAM role, policy, and instance profile access.
- `s3_bucket.tf` — S3 bucket and uploaded web page.
- `index.html` — web page uploaded to S3 and copied to the EC2 instance.
- `ec2_index_page.png` — project image.

Terraform state files can contain sensitive infrastructure details. Keep local
state files private and do not commit them to version control.
