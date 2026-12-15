# terraform-udemy

Udemy の講座で、AWS の CloudFormation と Terraform を学んだときのコードです。

| パス | 内容 |
| --- | --- |
| `udemy/cloudformation` | CloudFormation のテンプレート。EC2 インスタンス、VPC、サブネット、ルートテーブルなどを順に作る |
| `udemy/terraform/hello-world` | EC2 インスタンスを 1 台作る最小構成 |
| `udemy/terraform/template` | 新しい構成を始めるときのひな形 |
| `udemy/terraform/workspase` | VPC、パブリックとプライベートのサブネット、ルートテーブル、インターネットゲートウェイ、セキュリティグループ（Web、App、運用管理、DB） |
| `.circleci/config.yml` | CircleCI の練習用ワークフロー（元のリポジトリ用。このリポジトリでは動かない） |

## 使い方

Terraform のバージョンは `.terraform-version`（0.14.6）で指定しています。リージョンは `ap-northeast-1` です。AWS の認証情報を設定してから、各ディレクトリで実行します。

```bash
cd udemy/terraform/workspase
terraform init
terraform plan
terraform apply
```

実際に AWS のリソースが作られ、料金がかかります。試したあとは `terraform destroy` で削除してください。

## 由来

元は `mohakuu/infra` リポジトリでした。2023 年 9 月から 11 月に作成し、`main` ブランチをコミット履歴ごと取り込んでいます。
