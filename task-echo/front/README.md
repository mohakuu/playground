# task-echo/front

[task-echo/api](../api/) を使うタスク管理アプリの画面です。Create React App で作成しました。

## 使っているもの

- React 18、TypeScript
- TanStack Query（サーバーの状態管理）
- Zustand（画面の状態管理）
- React Router、axios
- Tailwind CSS、Heroicons

## 構成

| ディレクトリ | 役割 |
| --- | --- |
| `src/components` | ログイン画面（`Auth`）、タスク一覧（`Todo`）、タスクの行（`TaskItem`） |
| `src/hooks` | API の呼び出しとエラー処理 |
| `src/store` | 編集中のタスクを持つ Zustand のストア |
| `src/types` | 型定義 |

## 起動

`.env.example` をもとに `.env` を作成し、`REACT_APP_API_URL` に API の URL を設定します。

```bash
npm install
npm start
```

ブラウザで `http://localhost:3000` を開きます。
