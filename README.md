# Wallet Chroicles

## 開発環境の操作

Makefileを使用してDocker Composeの操作を簡略化しています。

- `make help`：コマンド一覧
- `make up`：開発環境の起動
- `make down`：開発環境の停止

### データベースのマイグレーション

1. `make makemigrations`：マイグレーションファイルの生成
2. `make migrate-plan`：適用計画の確認
3. `make migrate`：DBへのマイグレーション適用

マイグレーションの適用には専用のDBロールを使用します。
適用前に必ず計画と接続先を確認してください。
