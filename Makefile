.DEFAULT_GOAL := help

.PHONY: init
init: ## すべてのTerraformモジュールを初期化する
	terraform -chdir=./infra/terraform init -backend-config=stg.tfbackend -reconfigure
	terraform -chdir=./infra/terraform/api init -backend-config=stg.tfbackend -reconfigure

.PHONY: plan-base
plan-base: ## 実行基盤を管理するTerraformモジュールの変更差分を表示する
	terraform -chdir=./infra/terraform plan -var="env=stg"

.PHONY: apply-base
apply-base: ## 実行基盤を管理するTerraformモジュールの変更を適用する
	terraform -chdir=./infra/terraform apply -var="env=stg"

.PHONY: plan-api
plan-api: ## APIの実行環境を管理するTerraformモジュールの変更差分を表示する
	terraform -chdir=./infra/terraform/api plan -var="api_image_tag=$$(git rev-parse origin/production)" -var="env=stg"

.PHONY: apply-api
apply-api: ## APIの実行環境を管理するTerraformモジュールの変更を適用する
	terraform -chdir=./infra/terraform/api apply -var="api_image_tag=$$(git rev-parse origin/production)" -var="env=stg"

.PHONY: destroy-expensive
destroy-expensive: ## 費用のかかるリソースを削除する
	terraform -chdir=./infra/terraform/api destroy -var="api_image_tag=$$(git rev-parse origin/production)" -var="env=stg" -auto-approve \
	  -target=aws_ecs_service.api \
	  -target=aws_lb.api
	terraform -chdir=./infra/terraform destroy -var="env=stg" -auto-approve \
	  -target=aws_eip.nat_a \
	  -target=aws_eip.bastion \
	  -target=aws_eip_association.bastion \
	  -target=aws_nat_gateway.a \
	  -target=aws_route_table.private_a \
	  -target=aws_route_table_association.private_a \
	  -target=aws_route_table_association.private_c

.PHONY: help
help: ## ヘルプを表示する
	@grep -E '^[a-zA-Z_-]+:.*?## .*$$' $(firstword $(MAKEFILE_LIST)) \
      | awk 'BEGIN {FS = ":.*?## "}; {printf "\033[36m%-23s\033[0m %s\n", $$1, $$2}'
