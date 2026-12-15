# playground

Ruby、JavaScript、Go、Python、Rust で作った Web アプリ、CLI、ツールをまとめています。

| プロジェクト | 内容 |
| --- | --- |
| [ruby](ruby/) | Ruby の基礎と Rails の質問掲示板 |
| [express-blog](express-blog/) | Express と MongoDB のブログ |
| [go](go/) | Go の基礎と SQLite を使った Todo アプリ |
| [farm-todo](farm-todo/) | FastAPI、React、MongoDB の Todo アプリ |
| [rust-language](rust-language/) | Rust の型、所有権、トレイト、単体テスト |
| [rust-projects](rust-projects/) | RPN 電卓、数独、マンデルブロ集合、actix-web と Diesel の Todo API |
| [django](django/) | Django、Django REST Framework、Next.js、GraphQL、DRF の API ひな形 |
| [front_react](front_react/) | React Hooks を使った UI |
| [express-ts](express-ts/) | Express と TypeScript の Todo API |
| [nest_guide](nest_guide/) | NestJS の最小構成 |
| [responder_qs](responder_qs/) | Python の Responder クイックスタート |
| [next-blog](next-blog/) | Next.js、Storybook、Contentful を使ったブログ |
| [sandbox](sandbox/) | Git のブランチ操作 |
| [virtual-environment](virtual-environment/) | Docker 上の Ubuntu 環境 |
| [task-echo](task-echo/) | Go（Echo）の API と React のフロントによるタスク管理 |
| [tauri-app](tauri-app/) | Tauri と Next.js のデスクトップアプリ |
| [terraform-udemy](terraform-udemy/) | Udemy 講座の Terraform と CircleCI |
| [jupyter](jupyter/) | Jupyter ノートブック（CTF、Stable Diffusion WebUI） |

開発ルールは [AGENTS.md](AGENTS.md) を参照してください。

## ローカル開発

Codex Cloud の Debian 13（x86_64）環境では、リポジトリのルートでセットアップを実行できます。Node.js と npm、uv、Docker、C/C++ ビルドツールが必要です。

```bash
bash scripts/setup.sh
```

アプリごとに次のコマンドを別々のターミナルで実行します。Express と FARM のフロントエンドはどちらもポート 3000 を使うため、切り替えて起動してください。

| アプリ | 起動コマンド | 確認先 |
| --- | --- | --- |
| MongoDB | `bash scripts/start.sh mongo` | ローカルのポート 27017 |
| Express | MongoDB を起動し、`bash scripts/start.sh express-seed` を実行してから `bash scripts/start.sh express` | ポート 3000 の `/` |
| FARM | MongoDB を起動し、`bash scripts/start.sh farm-api` と `bash scripts/start.sh farm-front` | ポート 3010 の `/`、ポート 3000 の `/` |
| Go Todo | `bash scripts/start.sh go-todo` | ポート 3014 の `/login` |
| Rails | `bash scripts/start.sh rails` | ポート 3015 の `/questions/new` |
| Django / Next.js | `bash scripts/start.sh django-rest` と `bash scripts/start.sh django-front` | ポート 3011 の `/api/list-post/`、ポート 3013 の `/` |
| Django GraphQL | `bash scripts/start.sh django-graphql` | ポート 3012 の `/graphql/` |

このセットアップは上の起動表にあるアプリを対象としており、`.setup/` に言語ランタイムとビルド出力を保存します。個別の手順は各プロジェクトの README やマニフェストを参照してください。既存の Rails コントローラーテストはルート名と質問 ID の問題で 6 件エラーになります。Rust の `culccli` はソースとロック済みの clap の API が一致していないため、コンパイルには修正が必要です。Express の画面用アセットはロック済み npm パッケージから配置しています。旧 Gulp ビルドには `node-sass` の互換性問題があります。
