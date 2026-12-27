# nakamise-contracts

nakamise の全サービスが使う、API とイベントの定義です。Protocol Buffers で書き、Go のコードを生成します。

## 使い方

```bash
go get github.com/tsutsumi389/nakamise-contracts@latest
```

- API: `gen/go/nakamise/<サービス>/v1/<サービス>v1connect`
- イベント: `gen/go/nakamise/<サービス>/v1`
- イベントの封筒: `gen/go/nakamise/event/v1`

## 定義を変えるとき

1. `proto/` を編集する。
2. `make generate` を実行し、`gen/` もコミットする。必要なのは Go だけです。
3. `make check` と `make breaking` を通す。

サービスの実装より先に、ここの変更を取り込みます。

## 決まり

- 変更は項目の追加を基本にします。番号の再利用、型の変更、項目の削除は CI が止めます。
- 壊す必要があるときは `v2` のパッケージを並べて作り、使われなくなってから `v1` を消します。
- イベントは「起きたこと」を過去形で名付けます。例: `ReservationConfirmed`
- イベントには、受け取り側が処理に使う値を入れます。個人情報は入れず、IDで参照します。
- `sample` はひな型用の見本です。業務の定義には使いません。
