;; lookup 本体がインストールされた場所
(add-to-list 'load-path "~/path/to/lookup")
(require 'lookup)

;; 検索対象の辞書一覧
(setq lookup-search-agents
      '(
        ;; 自作用語辞書（ndtext）
        (ndtext "~/path/to/mydict.txt")
      ))

;; default モジュールで全辞書使用
(setq lookup-search-modules '(("default" t)))

;; キーバインド例
(define-key ctl-x-map "l" 'lookup)
(define-key ctl-x-map "y" 'lookup-region)
(define-key ctl-x-map "\C-y" 'lookup-pattern)

;; Splash 画面非表示
(setq lookup-enable-splash nil)
