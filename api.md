# EC API 仕様書（Mini EC Frontend 対応 / DBなし・インメモリOK）

## 概要
この仕様書は、配布される React フロント（Mini EC）が呼び出す API を定義します。  
バックエンドは **Go + Echo** を想定しますが、実装方法は自由です。  
DBは不要（Day3以降で導入）。今回は **インメモリ**で状態を保持して構いません。

- Base URL: `http://localhost:8080`
- Content-Type: `application/json`
- 認証：なし

---

## 共通仕様

### CORS
フロント（別ポート）からアクセスできるように **CORS を許可**してください。

### エラーレスポンス（共通）
HTTP ステータスが 4xx/5xx の場合、以下の形式で返してください。

```json
{
  "error": {
    "code": "INVALID_ARGUMENT",
    "message": "qty must be between 1 and 99",
    "details": {
      "field": "qty"
    }
  }
}
```

- `error.code` 例
  - `INVALID_ARGUMENT`（バリデーションエラー）
  - `NOT_FOUND`（存在しない）
  - `CONFLICT`（状態不整合：任意）
  - `INTERNAL`（想定外）

※ `details` は任意。なくてもOKです。

---

## データモデル

### Product
```json
{
  "id": "p_001",
  "name": "Basic T-Shirt",
  "description": "Cotton 100%",
  "priceYen": 1980,
  "imageUrl": "https://example.com/images/p_001.jpg",
  "inStock": true
}
```

- `id` は文字列（例：`p_001`）
- 商品データは固定配列でよい（DB不要）

### Cart
```json
{
  "cartId": "default",
  "items": [
    {
      "itemId": "ci_001",
      "productId": "p_001",
      "name": "Basic T-Shirt",
      "priceYen": 1980,
      "qty": 2,
      "subtotalYen": 3960
    }
  ],
  "totalYen": 3960
}
```

- `cartId` は固定でよい（例：`default`）
- カートは「単一カート」でよい（ユーザー概念なし）
- `subtotalYen = priceYen * qty`
- `totalYen = items の subtotalYen 合計`

### Order 作成リクエスト
```json
{
  "customer": { "name": "Taro Yamada", "email": "taro@example.com" },
  "shipping": { "address1": "1-2-3", "city": "Fukuoka", "postalCode": "812-0000" }
}
```

### Order 作成レスポンス
```json
{
  "orderId": "o_0001",
  "totalYen": 3960,
  "createdAt": "2026-02-21T13:00:00+09:00"
}
```

- `createdAt` は ISO8601 形式の文字列

---

## エンドポイント一覧

## 0. Health
### GET `/health`
**Response 200**
```json
{ "ok": true }
```

---

## 1. Products

### 1.1 商品一覧
### GET `/products`

**Query（任意）**
- `q`: 検索文字列（部分一致でよい）

**Response 200**
```json
{
  "items": [ /* Product[] */ ],
  "total": 1
}
```

- `total` はフィルタ後の件数

---

### 1.2 商品詳細
### GET `/products/:id`

**Response 200**
```json
/* Product */
```

**Response 404**
```json
{
  "error": { "code": "NOT_FOUND", "message": "product not found", "details": { "id": "p_999" } }
}
```

---

## 2. Cart

### 2.1 カート取得
### GET `/cart`

**Response 200**
```json
/* Cart */
```

---

### 2.2 カートに追加
### POST `/cart/items`

**Request**
```json
{ "productId": "p_001", "qty": 2 }
```

**Validation**
- `productId` 必須
- `qty` 必須、`1 <= qty <= 99`
- `productId` が存在しない場合は 404

**挙動（一般的ECの簡易版）**
- すでにカートに同じ `productId` がある場合：
  - そのアイテムの `qty` を加算してよい（推奨）
  - もしくは別行で追加でもよい  
どちらでもOK。ただし **READMEに挙動を書くこと**。

**Response 201**
```json
{ "itemId": "ci_001" }
```

**Response 400（例）**
```json
{
  "error": { "code": "INVALID_ARGUMENT", "message": "qty must be between 1 and 99", "details": { "field": "qty" } }
}
```

**Response 404（product not found）**
```json
{
  "error": { "code": "NOT_FOUND", "message": "product not found", "details": { "id": "p_999" } }
}
```

---

### 2.3 数量変更
### PATCH `/cart/items/:itemId`

**Request**
```json
{ "qty": 3 }
```

**Validation**
- `qty` 必須、`1 <= qty <= 99`

**Response 200**
```json
{ "ok": true }
```

**Response 404**
```json
{
  "error": { "code": "NOT_FOUND", "message": "cart item not found", "details": { "itemId": "ci_999" } }
}
```

---

### 2.4 アイテム削除
### DELETE `/cart/items/:itemId`

**Response 200**
```json
{ "ok": true }
```

**Response 404**
```json
{
  "error": { "code": "NOT_FOUND", "message": "cart item not found", "details": { "itemId": "ci_999" } }
}
```

---

### 2.5 カート全削除
### DELETE `/cart`

**Response 200**
```json
{ "ok": true }
```

---

## 3. Orders

### 3.1 注文作成（チェックアウト）
### POST `/orders`

**Request**
```json
{
  "customer": { "name": "Taro Yamada", "email": "taro@example.com" },
  "shipping": { "address1": "1-2-3", "city": "Fukuoka", "postalCode": "812-0000" }
}
```

**Validation（最低限）**
- カートが空の場合：400（`INVALID_ARGUMENT`）例：`"cart is empty"`
- `customer.name` 必須
- `customer.email` 必須（簡易でOK：`@` を含む程度でもよい）
- `shipping.address1` 必須

**Response 201**
```json
{
  "orderId": "o_0001",
  "totalYen": 3960,
  "createdAt": "2026-02-21T13:00:00+09:00"
}
```

**副作用**
- 注文成功時、カートを空にしてよい（一般的な動き）

---

## 動作要件（今回の目的：リクエスト受付とレスポンス）
最低限、以下を満たしてください：
- JSON decode 失敗 → 400（`INVALID_ARGUMENT`）
- バリデーション違反 → 400（`INVALID_ARGUMENT`）
- 存在しない ID → 404（`NOT_FOUND`）
- 想定外 → 500（`INTERNAL`）

推奨：
- リクエストログ（method/path/status/latency）
- panic recover（落ちない）

---

## curl 動作確認例
```bash
# health
curl -s http://localhost:8080/health

# products
curl -s http://localhost:8080/products
curl -s http://localhost:8080/products/p_001

# cart
curl -s http://localhost:8080/cart
curl -s -X POST http://localhost:8080/cart/items \
  -H 'Content-Type: application/json' \
  -d '{"productId":"p_001","qty":2}'

curl -s -X PATCH http://localhost:8080/cart/items/ci_001 \
  -H 'Content-Type: application/json' \
  -d '{"qty":3}'

curl -s -X DELETE http://localhost:8080/cart/items/ci_001
curl -s -X DELETE http://localhost:8080/cart

# order
curl -s -X POST http://localhost:8080/orders \
  -H 'Content-Type: application/json' \
  -d '{"customer":{"name":"Taro","email":"taro@example.com"},"shipping":{"address1":"1-2-3","city":"Fukuoka","postalCode":"812-0000"}}'
```
