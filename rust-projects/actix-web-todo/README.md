# actix-web-todo

rust web framework actix-web todo アプリケーション

## setup

.env.exampleを参考に .envを作成

diesel_cliのインストール

```bash
cargo install diesel_cli
```

docker環境構築

```bash
make build
make run
diesel migration run
```
