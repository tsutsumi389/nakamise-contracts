# nakamise-contracts

@README.md

## 検査

```sh
make generate  # proto/ を変えたあと。gen/ もコミットする
make check
make breaking  # main と比べて、互換性を壊していないか
```

- `gen/` は手で直しません。CI は、`make generate` の結果とコミットの中身が違うと失敗します。
- `make breaking` は手元の `main` と比べます。先に `main` を最新にしてください。
- `make breaking` が失敗したら、設定を緩めず、項目の追加か `v2` で対応します。

## 書き方

- 1サービスに `<サービス>_service.proto`（API）と `<サービス>_event.proto`（イベント）を置きます。
- 金額は円の `int64` で、名前を `_yen` で終えます。商品の価格は税込みです。
- 店舗のイベントでは、店舗を封筒の `shop_id` で表します。
- 作成や注文のように2回行われると困るAPIには `idempotency_key` を持たせます。
- 項目の意味や、値が空のときの扱いを、日本語のコメントで書きます。コミットの文も日本語です。

## 使う側への反映

main に入った後のコミットIDで、使う側の版を上げます。タグは使いません。

- Go のサービスと nakamise-platform: `go get github.com/tsutsumi389/nakamise-contracts@<コミットID>`
- nakamise-storefront: README の `npm install`

新しいサービスのAPIは、nakamise-platform の `deploy/gateway/routes.yaml` にも入口を足します。
