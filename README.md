# 📘 lookup-ndsary-dict-template

> **Emacs `lookup.el` + ndtext バックエンドで使う、自作用語辞書テンプレート**

このリポジトリは、ネットワーク技術メモ・研究用語・社内用語などを
**Emacs 上で高速に引ける自作辞書として管理するテンプレート**です。

`lookup.el` により、Emacs バッファ上の単語にカーソルを置いて
`C-x y` で即検索できます。

---

## ✨ Features

* `ndtext` バックエンドを使用（追加ツール不要）
* シンプルなテキスト形式で辞書を管理
* 複数 PC で GitHub 共有して知識ベースとして利用可能
* EPWING / ndsary / ndtext を混在させて検索統合

---

## 📦 Requirements

* macOS / Linux / WSL2
* Emacs + `lookup.el` がセットアップ済み
* TEXT 辞書だけで使える（`sary` などのインデックス不要）

---

## 📁 Repository structure

```text
lookup-ndsary-dict-template/
├── README.md
├── dict/
│   └── mydict.txt       # 用語集本体（テキスト）
└── emacs/
    └── lookup-config-example.el  # Emacs 設定例
```

---

## 📝 Dictionary format

`dict/mydict.txt` に 1 行 1 単語で記述します：

```
見出し <TAB> 本文
```

### 例：

```
AFTR    DS-LiteでIPv4パケットを終端するトンネル終端装置。Address Family Transition Router。
CRC     Cyclic Redundancy Check。誤り検出方式の一種。Hamming weight と関係する。
transix NTT-MEが提供するIPoE接続サービス。DS-LiteのAFTR利用方式などが特徴。
JANOG   Japan Network Operators' Group。日本のネットワーク技術者コミュニティ。
PTS     Sandvine Policy Traffic Switch。DPI装置の一種。
```

> 🔖 `TAB` 区切り推奨。スペース区切りでも動きますが検索精度が下がることがあります。

---

## 🛠 Emacs Configuration

`init.el` または `early-init.el` に以下を追加：

```elisp
;; lookup 本体がインストールされた場所
(add-to-list 'load-path "~/.emacs.d/local-lisp/lookup/lookup")
(require 'lookup)

;; 検索対象の辞書一覧
(setq lookup-search-agents
      '(
        ;; 自作用語辞書（ndtext）
        (ndtext "~/Documents/Dev/lookup-ndsary-dict-template/dict/mydict.txt")

        ;; 例: 他の辞書も併用できる
        ;; (ndeb "/Users/emi/Library/Dict/kojien")
      ))

;; default モジュールで全辞書使用
(setq lookup-search-modules '(("default" t)))

;; キーバインド例
(define-key ctl-x-map "l" 'lookup)
(define-key ctl-x-map "y" 'lookup-region)
(define-key ctl-x-map "\C-y" 'lookup-pattern)

;; Splash 画面非表示
(setq lookup-enable-splash nil)
```

---

## ▶ Usage

### 1. Emacs で用語を検索

* カーソルを用語の上に置く → `C-x y`
* または `C-x l` → `AFTR` → Enter

### 2. 辞書を拡張する

```
$ vim dict/mydict.txt
```

用語を追記 → 保存 → Emacsで再検索可能。

---

## 🧠 Recommended workflow

| 目的            | 方法                      |
| ------------- | ----------------------- |
| 研究メモ・学習ログを辞書化 | `dict/research.txt` を追加 |
| ネットワーク用語を分類   | `dict/network.txt` など分割 |
| 会社ドキュメント辞書化   | private repo として管理      |
| 用語間リンク        | 文章内で別用語を参照する            |

---

## 🪜 Future enhancement ideas

* GitHub Actions で Lint / format チェック
* org / yaml / csv から生成するスクリプト追加
* モジュール分割で辞書セット切り替え
* デスクトップ検索（Spotlight / ripgrep）との連携

---

## 📄 License

MIT (or change as you like)

---
