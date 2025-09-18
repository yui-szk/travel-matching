## インフラストラクチャ

### コマンド

- 認証

```shell
aws sso login --profile="sot-sandbox"
export AWS_PROFILE="sot-sandbox"
```

- base-init

```shell
terraform -chdir=./infra/terraform init -backend-config=stg.tfbackend -reconfigure
```

- base-plan

```shell
terraform -chdir=./infra/terraform plan -var="env=stg"
```

- base-apply

```shell
terraform -chdir=./infra/terraform apply -var="env=stg"
```

- api-init

```shell
terraform -chdir=./infra/terraform/api init -backend-config=stg.tfbackend -reconfigure
```

- api-plan

```shell
terraform -chdir=./infra/terraform/api plan -var="env=stg"
```

- api-apply

```shell
terraform -chdir=./infra/terraform/api apply -var="env=stg"
```

### Terraform管理対象外

- Terraformステートファイルを管理するAmazon S3のバケット
  - intern-202509-stg-tf-remote-state
- AWS Systems Manager Parameter Storeのパラメータ
