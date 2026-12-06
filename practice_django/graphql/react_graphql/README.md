# GraphQL フロントエンド

React、Apollo Client、Material UI で社員と部署を検索・管理する練習アプリです。データと認証は [Django GraphQL API](../django_graphql/) が扱います。

## 起動

Node.js 16.20.2 を使います。Django GraphQL API を起動し、`http://127.0.0.1:8000/graphql/` で接続できる状態にします。リポジトリのルートから次を実行します。

```bash
cd django/graphql/react_graphql
npm ci
npm start
```

開発サーバーが起動したら `http://localhost:3000` を開きます。

ルートのセットアップを済ませている場合は、リポジトリのルートで `bash scripts/start.sh django-graphql` を実行すると API がポート 3012 で起動します。その場合はフロントエンドのディレクトリで接続先を指定して起動します。

```bash
REACT_APP_GRAPHQL_ENDPOINT=http://127.0.0.1:3012/graphql/ npm start
```

## テストとビルド

```bash
CI=true npm test -- --watchAll=false --runInBand
CI=true npm run build
```

GitHub Actions は、このフロントエンドまたはワークフローを変更したときに同じテストとビルドを実行します。
