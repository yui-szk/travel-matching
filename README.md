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

- base-destroy-expensive

```shell
terraform -chdir=./infra/terraform destroy -var="env=stg" \
  -target=aws_eip.nat_a \
  -target=aws_nat_gateway.a \
  -target=aws_route_table.private_a \
  -target=aws_route_table_association.private_a \
  -target=aws_route_table_association.private_c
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

- GitHub Actionsが利用するIAM IDプロバイダ
  - token.actions.githubusercontent.com
- GitHub Actionsが利用するIAMポリシー
  -  intern-202509-stg-github-actions
- Terraformステートファイルを管理するAmazon S3のバケット
  - intern-202509-stg-tf-remote-state
- 踏み台サーバ向けキーペア
  - intern-202509-stg-bastion
- AWS Systems Manager Parameter Storeのパラメータ
  - /intern-202509/stg/*
