# playground

Ruby、JavaScript、Go、Python、Rust の練習コードとサンプルアプリをまとめたリポジトリです。各プロジェクトのソースとコミット履歴を引き継いでいます。

| プロジェクト | 内容 | 取り込み元ブランチ |
| --- | --- | --- |
| [practice_ruby](practice_ruby/) | Ruby の基礎と Rails の質問掲示板 | `main` |
| [practic_express](practic_express/) | Express と MongoDB のブログ | `main` |
| [practice_golang](practice_golang/) | Go の基礎と SQLite を使った Todo アプリ | `main` |
| [farm-practice](farm-practice/) | FastAPI、React、MongoDB の Todo アプリ | `main` |
| [rust-practic](rust-practic/) | Rust の型、所有権、トレイト、単体テスト | `main` |
| [practice_rust](practice_rust/) | Rust の基礎、CLI、WebAssembly の練習 | `master` |
| [practice_django](practice_django/) | Django、Django REST Framework、Next.js、GraphQL のサンプル | `main` |
| [front_react](front_react/) | React Hooks の練習 | `main` |
| [express-ts](express-ts/) | Express と TypeScript の Todo API | `main` |
| [nest_guide](nest_guide/) | NestJS の最小構成 | `main` |
| [responder_qs](responder_qs/) | Python の Responder クイックスタート | `main` |
| [next-blog](next-blog/) | Next.js、Storybook、Contentful の試作 | `main` |
| [sandbox](sandbox/) | Git のブランチ操作の練習 | `main` |
| [virtual-environment](virtual-environment/) | Docker で Ubuntu を起動する実験 | `main` |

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

このセットアップは上の起動表にあるアプリを対象としており、`.setup/` に言語ランタイムとビルド出力を保存します。追加した練習プロジェクトは各ディレクトリの README やマニフェストを参照してください。既存の Rails コントローラーテストはルート名と質問 ID の問題で 6 件エラーになります。Rust の `culccli` はソースとロック済みの clap の API が一致していないため、コンパイルには修正が必要です。Express の画面用アセットはロック済み npm パッケージから配置しています。旧 Gulp ビルドには `node-sass` の互換性問題があります。
