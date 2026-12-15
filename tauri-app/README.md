# tauri-app

Tauri と Next.js で作った、チケットをカンバン形式で並べるデスクトップアプリの試作です。画面は Next.js（App Router）と shadcn/ui で作り、カードはドラッグで移動できます。ファイルの読み書きは Rust 側で行います。

## 構成

| パス | 役割 |
| --- | --- |
| `src` | Next.js の画面 |
| `src-tauri` | Tauri の Rust 側。チケットを JSON ファイルに保存、読み込みするコマンド（`create_ticket`、`save_ticket`、`read_ticket`）がある |
| `src-tauri/data/tickets.json` | チケットのサンプルデータ |
| `.github/workflows/release.yml` | macOS、Ubuntu、Windows 向けにビルドしてリリースするワークフロー（元のリポジトリ用。このリポジトリでは動かない） |

## 起動

Node.js、Rust、Tauri の前提ツールが必要です。`src-tauri/.env.example` をもとに `src-tauri/.env` を作成し、`TICKETS_FILE_PATH` にチケットの JSON ファイルのパスを設定します。

```bash
npm install
npm run tauri dev
```

画面だけを確認するときは `npm run dev` で Next.js を起動し、`http://localhost:3000` を開きます。

## デバッグ

`tauri dev` がクラッシュしたときは、バックトレースを有効にして起動します。

```bash
RUST_BACKTRACE=1 npm run tauri dev
```

Rust 側のログは `println!` で出力できます。

```rust
println!("Message from Rust: {}", msg);
```

## 由来

元は `mohakuu/tauri-app` リポジトリでした。2023 年 12 月から 2024 年 1 月に作成し、コミット履歴ごと取り込んでいます。
