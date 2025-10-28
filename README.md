# CardConnect（カードコネクト）

## 概要
**CardConnect** はカードゲーマー同士をオンライン／オフラインでつなぐマッチングプラットフォームです。  
Discord認証を活用してユーザーを安全に識別し、フレンドコード管理やルームマッチング、QRコードによる店舗・大会運用をサポートします。

---

## 主な機能

### 🔐 ユーザー認証
- Discord OAuth2 によるログインを採用
- 初回ログイン時に自動でユーザー情報を登録
- Discordのユーザー名・メール・アバター画像を同期
- 固有のフレンドコードを自動生成
- 運営者専用IDを判定し、ロール（`MASTER`）を自動付与

### 👤 ユーザープロフィール
- 自分のプロフィールを閲覧・編集可能  
  - 表示名（playerName）
  - Discord連携情報
  - フレンドコード
  - 役職（VISITOR / ORGANIZER / MASTER）
- プロフィール編集画面から直接更新可能

### 🧩 ユーザーロール
| ロール | 説明 |
|--------|------|
| `VISITOR` | 一般ユーザー（初回ログイン時のデフォルト） |
| `ORGANIZER` | イベント主催者、店舗スタッフなど |
| `MASTER` | システム管理者（運営専用） |

> コントローラー内で `model.addAttribute("isVisitor")` などの属性を渡し、  
> 画面ごとに表示制御を実現しています。

---

## 🏗 現在の進行状況

### 完了済み
- [x] Spring Boot プロジェクト構成
- [x] Discord OAuth2 認証連携（Spring Security）
- [x] ユーザー登録・更新ロジック（`UserService`）
- [x] ユーザープロフィール表示（`UserController`）
- [x] プロフィール編集機能（`profile_edit.jsp`）
- [x] ロール判定のEnum統一（`AccountRole`）
- [x] ログイン中ユーザー情報の取得・反映

### 実装中
- [ ] ルーム作成機能の再設計  
  - ルームIDの自動生成  
  - Discord連携 or QRコードルーム選択  
  - 有効期限／人数／ルール設定  
- [ ] ルーム参加・マッチング管理
- [ ] QRコード発行ボタンの実装（イベント向け）
- [ ] Discordサーバーへのルーム遷移（Bot連携）

---

## 💡 今後の実装予定

| 機能 | 概要 |
|------|------|
| ルーム状態管理 | WAITING / MATCHED / CLOSED / EXPIRED などをEnumで管理 |
| Discord遅延生成 | 「Discordルームを開く」ボタンでチャンネル生成 |
| QRコード連携 | オフライン大会・店舗用のルーム生成 |
| イベント運営機能 | ORGANIZER専用の大会・店舗管理画面 |
| ルーム検索／履歴 | タイトル・ルール・人数で検索、過去対戦の履歴保存 |
| 通知機能 | Discord DM や サイト内通知によるマッチング完了通知 |

---

## 🧱 使用技術

| 分類 | 技術 |
|------|------|
| 言語 | Java 17 |
| フレームワーク | Spring Boot / Spring Security / OAuth2 Client |
| ビュー | JSP / JSTL / Bootstrap |
| ビルドツール | Maven |
| IDE | Eclipse |
| データベース | MySQL（予定） |
| バージョン管理 | Git / GitHub |

---

## ⚙️ ディレクトリ構成（抜粋）
CardConnect/
├── src/
│ ├── main/java/com/cardconnect/
│ │ ├── controller/
│ │ │ └── UserController.java
│ │ ├── entity/
│ │ │ ├── User.java
│ │ │ └── AccountRole.java
│ │ ├── repository/
│ │ │ └── UserRepository.java
│ │ ├── service/
│ │ │ └── UserService.java
│ │ └── CardConnectApplication.java
│ └── main/webapp/WEB-INF/views/
│ ├── user/
│ │ ├── profile.jsp
│ │ └── profile_edit.jsp
│ └── index.jsp
└── pom.xml


---

## 🔑 開発メモ
- Discord OAuthの登録情報は `.env` または `application.yml` に記述
- MASTER用のDiscord IDは `UserService` 内の定数で管理  
  （例：`MASTER_DISCORD_ID = "578199124151631883";`）
- 開発中は Tomcat を内蔵した Spring Boot アプリとして起動可能

---

## 📅 今後の開発ステップ（予定）
1. **ルーム仕様の最終確定**
2. `Room` エンティティ設計と `RoomController` 実装
3. ルーム作成フォーム (`create_room.jsp`) の再構築
4. QRコード生成ボタンの実装
5. Discord Bot API 連携テスト
6. ORGANIZER 機能（イベント管理画面）着手

---

## 🧩 コントリビューション
開発・設計・UI改善に協力いただける方は、  
Pull Request もしくは Discord サーバー内で提案をお願いします。

---

## 📜 ライセンス
MIT License © 2025 CardConnect Project

