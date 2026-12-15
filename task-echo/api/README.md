# task-echo/api

Go の Echo で作ったタスク管理の REST API です。データベースは PostgreSQL、ORM は GORM を使います。

## 構成

| ディレクトリ | 役割 |
| --- | --- |
| `router` | ルーティング、CORS、CSRF、JWT の設定 |
| `controller` | リクエストとレスポンスの処理 |
| `usecase` | アプリケーションのロジック |
| `repository` | データベースへのアクセス |
| `validator` | 入力値の検証（ozzo-validation） |
| `model` | User と Task のモデル |
| `db` | データベース接続 |
| `migrate` | テーブル作成 |

## エンドポイント

| メソッド | パス | 内容 |
| --- | --- | --- |
| POST | `/signup` | ユーザー登録 |
| POST | `/login` | ログイン（JWT を Cookie に保存） |
| POST | `/logout` | ログアウト |
| GET | `/csrf` | CSRF トークンの取得 |
| GET、POST、PUT、DELETE | `/tasks` 以下 | タスクの一覧、作成、更新、削除（要ログイン） |

## 起動

Go 1.20 と Docker が必要です。`.env.example` をもとに `.env` を作成してから、次を実行します。

```bash
# PostgreSQL を起動する（ポート 5434）
docker compose up -d

# テーブルを作成する
GO_ENV=dev go run migrate/migrate.go

# API を起動する（ポート 8080）
GO_ENV=dev go run .
```

データベースを片付けるときは次を実行します。

```bash
docker compose rm -s -f -v
```
