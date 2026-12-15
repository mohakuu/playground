# djangorest-api-base

Django REST Framework で API を作るときのひな形です。JWT 認証、Swagger、ER 図の出力、Lint の設定を入れています。

## 主な機能

- ユーザー、グループ、タグ、タスクの API（`/api/users/`、`/api/groups/`、`/api/tags/`、`/api/tasks/`）
- JWT 認証（`/api/token/`、`/api/token/refresh/`）
- API ドキュメント（`/swagger/`、`/redoc/`）
- 共通のモデル基底クラスとマネージャー（`src/common/models`）
- タグとタスクのフィクスチャ（`src/common/fixtures/transaction`）

## 構成

| パス | 役割 |
| --- | --- |
| `src/config` | 設定と URL |
| `src/api/v1` | ビュー、シリアライザー、権限、URL |
| `src/common` | モデル、マイグレーション、管理画面、フィクスチャ |
| `docs/er.png` | ER 図 |

## 起動

データベースは SQLite（`src/db.sqlite3`）を使います。

```bash
cd src
python -m venv venv
source venv/bin/activate
pip install -r requirements.txt
python manage.py migrate
python manage.py loaddata common/fixtures/transaction/tag.json common/fixtures/transaction/task.json
python manage.py runserver
```

`http://localhost:8000/swagger/` で API を確認できます。

`requirements.txt` には、MySQL、Redis、Celery、Google Cloud Storage など、今の設定では使っていないパッケージも含まれます。`mysqlclient` と `pygraphviz` のインストールには、それぞれのシステムライブラリが必要です。

## 開発用コマンド

ルートの `makefile` に Lint と整形のコマンドがあります。

```bash
make lint      # xenon、flake8、black でチェックする
make reformat  # isort と black で整形する
```

ER 図は次のコマンドで出力します。

```bash
cd src
python manage.py graph_models -a -o ../docs/er.png
```

![ER 図](docs/er.png)

`makefile` の `up`、`down`、`build` は `docker-compose.yml` を前提にしていますが、このファイルは含まれていません。

## 由来

元は `mohakuu/djangorest-api-base` リポジトリでした。2023 年 3 月に作成し、コミット履歴ごと取り込んでいます。
