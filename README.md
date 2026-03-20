# Mini EC (Frontend + API Spec) Starter

## 構成

| 役割 | 場所 | ポート |
|---|---|---|
| フロントエンド (React + Vite) | `frontend/` | 5173 |
| バックエンド (Go + Echo) | `backend/` | 8080 |

## フロント準備・起動

```bash
cd frontend
npm install
npm run dev
```

- 起動後、ブラウザで表示されたURL（例：`http://localhost:5173`）にアクセス

## バックエンド起動

```bash
cd backend
go run main.go
```

## Docker で起動（DB + Backend）

```bash
docker compose up --build
```

- DB は `MySQL 8`、Backend は `:8080` で起動します。
- DB 初回起動時に以下が自動実行されます。
  - `db/migrations/01_create_tables.sql`
  - `db/seeds/02_mock_data.sql`

停止:

```bash
docker compose down
```

DB を完全に初期化して再投入したい場合:

```bash
docker compose down -v
docker compose up --build
```

> 補足: 現在の `backend/main.go` は in-memory 実装のため、DB 接続処理はまだ使っていません。  
> ただし `docker-compose.yml` には将来の DB 実装用の環境変数を先に定義しています。

## カート仕様（挙動メモ）

同じ `productId` をカートに追加した場合、**既存アイテムの `qty` を加算**します。  
例：`p_001` が qty=2 の状態で `POST /cart/items` に `{"productId":"p_001","qty":1}` を送ると qty=3 になります。

## API Base URLの変更

デフォルトではフロントは `http://localhost:8080` を呼びます。  
変更したい場合は `frontend/.env` に設定してください。
