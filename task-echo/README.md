# task-echo

Go（Echo）の API と React のフロントエンドで作ったタスク管理アプリです。ユーザー登録とログインのあと、自分のタスクを追加、編集、削除できます。

| ディレクトリ | 内容 |
| --- | --- |
| [api](api/) | Echo、GORM、PostgreSQL の REST API。JWT を Cookie に入れて認証し、CSRF トークンで保護する |
| [front](front/) | React、TypeScript、TanStack Query、Zustand、Tailwind CSS の画面 |

## 起動の流れ

1. [api](api/) の手順で PostgreSQL と API を起動する（ポート 8080）。
2. [front](front/) の `.env` で `REACT_APP_API_URL` に API の URL を設定し、フロントエンドを起動する（ポート 3000）。

API の `.env` の `FE_URL` には、フロントエンドの URL を設定します。CORS の許可に使います。

## 由来

元は別々のリポジトリ（`mohakuu/task-go-echo-api` と `mohakuu/task-react-echo-front`）でした。2024 年 2 月に作成し、コミット履歴ごと取り込んでいます。
