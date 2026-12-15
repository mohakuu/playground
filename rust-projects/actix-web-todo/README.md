# actix-web-todo

Rust の Web フレームワーク actix-web で作った Todo の REST API です。データベースは PostgreSQL、ORM は Diesel を使います。

## エンドポイント

| メソッド | パス | 内容 |
| --- | --- | --- |
| GET | `/todos` | Todo の一覧 |
| POST | `/todos` | Todo の作成 |
| PUT | `/todos/{id}` | Todo の更新 |
| DELETE | `/todos/{id}` | Todo の削除 |

Todo は `id`、`title`、`completed`、`created_at`、`updated_at` を持ちます（`migrations` を参照）。

## 構成

| パス | 役割 |
| --- | --- |
| `src/main.rs` | サーバーの起動とルーティング |
| `src/todo.rs` | 各エンドポイントの処理 |
| `src/models.rs`、`src/schema.rs` | Diesel のモデルとスキーマ |
| `src/db.rs` | データベース接続 |
| `migrations` | テーブル作成の SQL |
| `d.sql` | データベースのダンプ |

## 起動

Docker と diesel_cli が必要です。`.env.example` をもとに `.env` を作成してから、次を実行します。

```bash
cargo install diesel_cli --no-default-features --features postgres
make build
make run
diesel migration run
```

API はポート 8000、PostgreSQL はポート 5432 で起動します。止めるときは `make down` を実行します。

## 由来

元は `mohakuu/actix-web-todo` リポジトリでした。2024 年 3 月に作成し、コミット履歴ごと取り込んでいます。
