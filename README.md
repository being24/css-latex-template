# カーリング科学シンポジウム 2027 予稿テンプレート（LaTeX）

カーリング科学シンポジウム 2027 の発表原稿（PDF 提出、1〜4 ページ）を作成するための LaTeX テンプレートです。upLaTeX（既定）と LuaLaTeX の両方に対応しています。

`being24/latex-template-ja` の `resume.cls` をベースに、1〜4 ページの予稿向けに単一ファイル構成（`subfiles` 不使用）へ簡素化しました。

## 同梱ファイル

- `css2027.cls`: クラスファイル（A4・2段組・余白上下 20 mm / 左右 18 mm・段間 8 mm・本文 10 pt・右上ヘッダ）
- `main.tex`: テンプレート本体兼執筆要領サンプル
- `bibliography.bbx` / `references.bib`: 参考文献スタイルおよびサンプル書誌ファイル（`biblatex` + `biber`）
- `.latexmkrc`: `latexmk` 設定（既定は upLaTeX、LuaLaTeX 切替可）
- `.devcontainer/devcontainer.json`: VS Code Dev Container 設定（`ghcr.io/being24/latex-docker:latest` + LaTeX Workshop）
- `figures/dummy.pdf`: 図挿入サンプル画像

## 使い方

### 1. Overleaf で使う場合

1. 配布 ZIP ファイルをダウンロードする
2. Overleaf で「New Project」→「Upload Project」から ZIP ファイルをアップロードする
3. 左上の「Menu」→「Compiler」を **LaTeX** に設定し、コンパイルする
   - LuaLaTeX を使う場合は、`.latexmkrc` の `$pdf_mode = 3;` を `$pdf_mode = 4;` に変更し、Compiler を **LuaLaTeX** に設定する
4. `main.tex` と `references.bib` を編集して PDF を出力する

### 2. ローカルの TeX 環境で使う場合

upLaTeX（既定）:

```sh
latexmk main.tex
```

LuaLaTeX を使う場合:

```sh
latexmk -lualatex main.tex
```

（常時 LuaLaTeX を使う場合は、`.latexmkrc` の `$pdf_mode = 3;` を `$pdf_mode = 4;` に変更してください）

### 3. VS Code Dev Container でビルドする場合

Docker と VS Code（拡張機能「Dev Containers」）があれば、ローカルに TeX 環境を構築せずにビルドできます。

1. リポジトリを clone または配布 ZIP を展開し、VS Code でフォルダを開く
2. 右下の通知またはコマンドパレットから **「Dev Containers: コンテナーで再度開く（Reopen in Container）」** を実行する
3. コンテナ起動後、`main.tex` を保存すると LaTeX Workshop が `.latexmkrc`（既定 upLaTeX）で自動ビルドする（ターミナルから `latexmk main.tex` の実行も可）

### 4. Docker CLI でビルドする場合

```sh
make pdf          # 既定（.latexmkrc の設定: upLaTeX）でビルド
make pdf-lualatex # LuaLaTeX でビルド
make zip          # 配布用 ZIP を生成
make clean        # 中間ファイルを削除
```

## ライセンス

CC0-1.0（[LICENSE](LICENSE) を参照）
