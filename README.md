# Promptly — 画像生成プロンプト共有

お気に入りの「雰囲気」の画像生成プロンプトを見つけて、ワンクリック／ワンタップでコピーして自分の生成にすぐ使えるアプリです。

Midjourney / DALL·E 3 / Stable Diffusion XL / Flux.1 / Niji v6 のプロンプトをギャラリーで閲覧・検索できます。

## 主な機能

- 🖼 **ギャラリー** — ムード別の雰囲気ビジュアル付きグリッド
- 📋 **ワンタップコピー** — プロンプト / ネガティブプロンプト / パラメータを個別 or まとめてコピー
- 🔢 **コピー数の表示** — どれだけコピーされた人気プロンプトかが分かる（端末ローカルで加算・永続化）
- 🔍 **検索** — タイトル・本文・タグ・作者・モデルを横断
- 🏷 **ムードフィルタ** — サイバーパンク / ドリーミー / ミニマル / ヴィンテージ / ネイチャー / ポートレート / ファンタジー / ダーク / アニメ

> 画像は外部依存ゼロの **決定論的グラデーション** で生成しているため、常に表示されます（プロンプトの雰囲気を表すビジュアル）。

## リポジトリ構成

```
.
├─ ios/Promptly/          # ネイティブ iOS アプリ（SwiftUI, iOS 17+, Xcode 26）
│  └─ Promptly/           # PromptlyApp / GalleryView / PromptCard / PromptDetailView ...
└─ src/                   # Web 版（Next.js 16 App Router + Tailwind v4）
```

## iOS 版（SwiftUI）

```bash
open ios/Promptly/Promptly.xcodeproj
# Xcode で ⌘R を押すとシミュレータで起動します
```

コピー数は `UserDefaults` に保存され、コピーするたびに増加します。

## Web 版（Next.js）

```bash
npm install
npm run dev      # http://localhost:3000
npm run build    # 本番ビルド
```

## 技術スタック

- **iOS**: Swift 6.2 / SwiftUI / Observation framework
- **Web**: Next.js 16 / React 19 / TypeScript / Tailwind CSS v4

---

※ 現在はサンプルデータによるデモです。投稿機能・バックエンド連携は今後の拡張ポイントです。
