# The shop project

This is the complete project from Chapter 14 of *Practical Infrastructure as Code with Terraform* by Ignjat Radojicic.

An order goes into an SQS queue. A Lambda function picks it up and writes a receipt to an S3 bucket. An order that fails three times is kept in a second queue.

## Folders

| Folder | What it is for |
|---|---|
| `bootstrap/dev`, `bootstrap/prod` | Creates the state bucket and the pipeline roles of one account. You run it once. |
| `environments/dev`, `environments/prod` | The environments. This is what you run every day. |
| `modules` | The network, the order system and the bootstrap, used by the folders above. |
| `.github/workflows` | Plan, apply and destroy with GitHub Actions. |

## Try it on your own machine

You need Terraform 1.12 or later, Docker and the AWS CLI. No AWS account is needed. The commands are for Bash, so use Git Bash or WSL on Windows.

Start LocalStack. In Git Bash, write `//var/run/docker.sock` with two slashes at the start.

```shell
docker run --rm -d --name localstack \
  -p 127.0.0.1:4566:4566 \
  -v /var/run/docker.sock:/var/run/docker.sock \
  localstack/localstack:4.14.0
```

Point the AWS provider at it. The access key is the number of the simulated account, `111111111111` for dev and `222222222222` for prod.

```shell
export AWS_ENDPOINT_URL=http://127.0.0.1:4566
export AWS_ENDPOINT_URL_S3_CONTROL=http://localhost.localstack.cloud:4566
export AWS_ACCESS_KEY_ID=111111111111
export AWS_SECRET_ACCESS_KEY=test
export AWS_REGION=us-east-1
export AWS_EC2_METADATA_DISABLED=true
```

Create the state bucket, and then the environment.

```shell
cd bootstrap/dev
terraform init
terraform apply

cd ../../environments/dev
terraform init
terraform apply
```

Send an order and read its receipt. The receipt can take a few seconds.

```shell
aws sqs send-message \
  --queue-url "$(terraform output -raw queue_url)" \
  --message-body '{"id": "1001", "total": "24.90"}'

aws s3 cp s3://acme-shop-dev-receipts/1001.txt -
```

Before you destroy the environment, empty the receipts bucket. S3 does not delete a bucket that still has files in it.

```shell
aws s3 rm s3://acme-shop-dev-receipts --recursive
terraform destroy
```

## Before you use it with a real AWS account

- Replace the account numbers, the bucket names and the `repository` value with your own.
- Move the state of the bootstrap into the new bucket. Chapter 14 shows how.
- Give the apply role a smaller policy than `AdministratorAccess` once you know which services you need.

## What was tested

The infrastructure was tested with Terraform 1.16.0 and LocalStack 4.14.0. The Terraform commands of the workflows were run on a local machine. The workflows themselves, the GitHub login and the approval step have not been run on GitHub or against real AWS.

## License

[Apache 2.0](LICENSE)
