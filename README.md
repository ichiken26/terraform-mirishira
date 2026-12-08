# terraform-mirisira

Qiitaで解説している「Terraformがまじでわからない人のためのTerraform入門」シリーズのサンプルリポジトリです！

## 作るもの

自分だけが使える計算履歴つきの四則演算API

```mermaid
flowchart LR
    U[自分のブラウザ] -->|Googleでログイン| A[Cloudflare Access<br>門番]
    A --> W[Cloudflare Workers<br>HTML + API入口]
    W -->|合言葉付き| R[Cloud Run<br>四則演算API]
    W --> D[(D1<br>計算履歴)]
    X[知らない人] -. 門前払い .-> A
    AR[Artifact Registry<br>Imageの置き場] -.-> R
```

## ディレクトリ

| ディレクトリ | 内容 |
| --- | --- |
| `basic/` | 本編（①〜⑧）, 章が進むごとに育っていきます |
| `practical/` | 応用編, トピックごとに独立 |

各章の完成形は `ch01`〜`ch08` のタグで確認

## 本編の章とディレクトリ

| 章 | 内容 | ディレクトリ |
| --- | --- | --- |
| ① | Terraformとは何ぞや | `basic/hello/` |
| ② | HCLとplan・apply・State | `basic/hello/` |
| ③ | Google Cloudに初めて触る | `basic/api/`, `basic/infra/` |
| ④ | Cloud Runに四則演算APIを載せる | `basic/infra/` |
| ⑤ | Cloudflareを足してマルチクラウドにする | `basic/worker/`, `basic/infra/` |
| ⑥ | Zero Trustで自分だけのAPIにする | `basic/infra/` |
| ⑦ | devとprodを分け、StateをCloud Storageに置く | `basic/infra/` |
| ⑧ | GitHub ActionsでTerraformのCI/CD | `.github/workflows/` |
