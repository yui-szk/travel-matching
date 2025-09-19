# SO Technologies インターン 2025

## API

### コマンド

```shell
# DB準備
docker compose up -d db

# APIサーバ立ち上げ
docker compose up api

# フォーマット
go tool goimports -w .

# リント
go tool staticcheck ./...

# テスト
go test ./...
```

## インフラストラクチャ

### コマンド

```shell
# 認証
aws sso login --profile="sot-sandbox"
export AWS_PROFILE="sot-sandbox"

# init
make init

# plan-base
make plan-base

# apply-base
make apply-base

# plan-api
make plan-api

# apply-api
make apply-api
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
